package serverclient;

import java.io.IOException;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArraySet;

import jakarta.websocket.OnClose;
import jakarta.websocket.OnError;
import jakarta.websocket.OnMessage;
import jakarta.websocket.OnOpen;
import jakarta.websocket.Session;
import jakarta.websocket.server.ServerEndpoint;


@ServerEndpoint("/chat")
public class ChatEndpoint {


    /*
     * Chat clients:
     *
     * Session -> Username
     */

    private static final Map<Session, String> clients =
            new ConcurrentHashMap<>();


    /*
     * Dashboard connections
     */

    private static final Set<Session> dashboards =
            new CopyOnWriteArraySet<>();


    /*
     * New WebSocket connection
     */

    @OnOpen
    public void onOpen(Session session) {

        clients.put(
                session,
                "Unknown"
        );

        System.out.println(
                "CONNECTED: "
                + session.getId()
        );
    }


    /*
     * Receive message
     */

    @OnMessage
    public void onMessage(
            String message,
            Session session) {


        System.out.println(
                "RECEIVED: "
                + message
        );


        /*
         * Dashboard registration
         */

        if (message.equals(
                "REGISTER_DASHBOARD"
        )) {

            clients.remove(session);

            dashboards.add(session);

            System.out.println(
                    "DASHBOARD CONNECTED: "
                    + session.getId()
            );

            sendClientList();

            return;
        }


        /*
         * Username registration
         */

        if (message.startsWith(
                "REGISTER_NAME:"
        )) {

            String username =
                    message.substring(
                            "REGISTER_NAME:".length()
                    ).trim();


            if (username.isEmpty()) {

                username =
                        "User-"
                        + session.getId();
            }


            clients.put(
                    session,
                    username
            );


            System.out.println(
                    "USER REGISTERED: "
                    + username
            );


            broadcastSystemMessage(
                    username
                    + " joined the chat"
            );


            sendClientList();

            return;
        }


        /*
         * Normal chat message
         */

        String username =
                clients.get(session);


        if (username == null ||
                username.equals("Unknown")) {

            return;
        }


        broadcastChatMessage(
                username,
                message
        );
    }


    /*
     * Client disconnected
     */

    @OnClose
    public void onClose(
            Session session) {


        if (dashboards.remove(session)) {

            System.out.println(
                    "DASHBOARD DISCONNECTED"
            );

            return;
        }


        String username =
                clients.remove(session);


        if (username != null &&
                !username.equals("Unknown")) {


            broadcastSystemMessage(
                    username
                    + " left the chat"
            );
        }


        sendClientList();


        System.out.println(
                "DISCONNECTED: "
                + session.getId()
        );
    }


    /*
     * WebSocket error
     */

    @OnError
    public void onError(
            Session session,
            Throwable error) {


        System.out.println(
                "WEBSOCKET ERROR: "
                + error.getMessage()
        );
    }


    /*
     * Broadcast normal chat message
     */

    private void broadcastChatMessage(
            String username,
            String message) {


        String json =
                "{"
                + "\"type\":\"chat\","
                + "\"username\":\""
                + escape(username)
                + "\","
                + "\"text\":\""
                + escape(message)
                + "\""
                + "}";


        sendToAllClients(json);
    }


    /*
     * Broadcast system notification
     */

    private void broadcastSystemMessage(
            String message) {


        String json =
                "{"
                + "\"type\":\"system\","
                + "\"text\":\""
                + escape(message)
                + "\""
                + "}";


        sendToAllClients(json);
    }


    /*
     * Send message to all chat clients
     */

    private void sendToAllClients(
            String message) {


        for (Session client :
                clients.keySet()) {


            if (client.isOpen()) {

                try {

                    client
                        .getBasicRemote()
                        .sendText(message);

                } catch (IOException e) {

                    e.printStackTrace();
                }
            }
        }
    }


    /*
     * Send active-client information
     * to dashboards
     */

    private void sendClientList() {


        StringBuilder json =
                new StringBuilder();


        json.append(
                "{"
                + "\"type\":\"clients\","
                + "\"clients\":["
        );


        boolean first = true;

        int activeCount = 0;


        for (Map.Entry<Session, String> entry :
                clients.entrySet()) {


            String username =
                    entry.getValue();


            if (username == null ||
                    username.equals("Unknown")) {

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
                            entry
                            .getKey()
                            .getId()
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


        String data =
                json.toString();


        for (Session dashboard :
                dashboards) {


            if (dashboard.isOpen()) {

                try {

                    dashboard
                        .getBasicRemote()
                        .sendText(data);

                } catch (IOException e) {

                    e.printStackTrace();
                }
            }
        }
    }


    /*
     * Escape JSON special characters
     */

    private String escape(
            String value) {


        if (value == null) {

            return "";
        }


        return value

                .replace(
                        "\\",
                        "\\\\"
                )

                .replace(
                        "\"",
                        "\\\""
                )

                .replace(
                        "\n",
                        "\\n"
                )

                .replace(
                        "\r",
                        "\\r"
                );
    }
}