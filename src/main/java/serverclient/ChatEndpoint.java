package serverclient;

import java.io.IOException;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArraySet;

import jakarta.websocket.OnClose;
import jakarta.websocket.OnMessage;
import jakarta.websocket.OnOpen;
import jakarta.websocket.Session;
import jakarta.websocket.server.ServerEndpoint;


@ServerEndpoint("/chat")
public class ChatEndpoint {


    private static final Map<Session, String> clients =
            new ConcurrentHashMap<>();


    private static final Set<Session> dashboards =
            new CopyOnWriteArraySet<>();



    @OnOpen
    public void onOpen(Session session) {

        clients.put(session, "Unknown");

        System.out.println(
                "Connection opened: " + session.getId()
        );
    }



    @OnMessage
    public void onMessage(
            String message,
            Session session) {


        System.out.println(
                "Received from "
                + session.getId()
                + ": "
                + message
        );


        // DASHBOARD REGISTRATION

        if (message.equals("REGISTER_DASHBOARD")) {

            clients.remove(session);

            dashboards.add(session);

            System.out.println(
                    "Dashboard registered"
            );

            sendClientList();

            return;
        }



        // USER REGISTRATION

        if (message.startsWith("REGISTER_NAME:")) {


            String username = message
                    .substring(
                            "REGISTER_NAME:".length()
                    )
                    .trim();


            if (username.isEmpty()) {

                username = "Client-" + session.getId();
            }


            clients.put(
                    session,
                    username
            );


            System.out.println(
                    "Username registered: "
                    + username
            );


            broadcastChat(
                    username + " joined the chat"
            );


            sendClientList();

            return;
        }



        // NORMAL MESSAGE

        String username =
                clients.getOrDefault(
                        session,
                        "Unknown"
                );


        if (!username.equals("Unknown")) {

            broadcastChat(
                    username + ": " + message
            );
        }

    }



    @OnClose
    public void onClose(Session session) {


        // Dashboard closing

        if (dashboards.remove(session)) {

            System.out.println(
                    "Dashboard disconnected"
            );

            return;
        }



        // Client closing

        String username =
                clients.remove(session);


        if (username != null &&
            !username.equals("Unknown")) {


            broadcastChat(
                    username + " left the chat"
            );

        }


        sendClientList();


        System.out.println(
                "Disconnected: "
                + session.getId()
        );

    }



    private void broadcastChat(String text) {


        String json =

                "{"
                + "\"type\":\"chat\","
                + "\"text\":\""
                + escape(text)
                + "\""
                + "}";


        for (Session client : clients.keySet()) {


            if (client.isOpen()) {


                try {

                    client.getBasicRemote()
                          .sendText(json);

                }

                catch (IOException e) {

                    e.printStackTrace();
                }

            }

        }

    }



    private void sendClientList() {


        StringBuilder json =
                new StringBuilder();


        json.append("{");

        json.append(
                "\"type\":\"clients\","
        );


        json.append(
                "\"clients\":["
        );


        boolean first = true;

        int activeCount = 0;



        for (Map.Entry<Session, String> entry
                : clients.entrySet()) {


            String username =
                    entry.getValue();


            if (username == null ||
                username.equals("Unknown") ||
                username.trim().isEmpty()) {

                continue;
            }


            if (!first) {

                json.append(",");
            }


            json.append("{");


            json.append(
                    "\"username\":\""
            );

            json.append(
                    escape(username)
            );

            json.append("\",");



            json.append(
                    "\"clientId\":\""
            );

            json.append(
                    escape(
                            entry.getKey().getId()
                    )
            );

            json.append("\"");


            json.append("}");


            first = false;

            activeCount++;

        }



        json.append("],");


        json.append(
                "\"activeCount\":"
        );

        json.append(activeCount);


        json.append("}");



        String message =
                json.toString();



        System.out.println(
                "Dashboard JSON: "
                + message
        );



        for (Session dashboard : dashboards) {


            if (dashboard.isOpen()) {


                try {

                    dashboard
                            .getBasicRemote()
                            .sendText(message);

                }

                catch (IOException e) {

                    e.printStackTrace();
                }

            }

        }

    }



    private String escape(String text) {


        return text

                .replace("\\", "\\\\")

                .replace("\"", "\\\"")

                .replace("\n", "\\n")

                .replace("\r", "\\r");

    }

}