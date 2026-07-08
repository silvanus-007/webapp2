package serverclient;

public class ClientIpConfigurator {

	public static void main(String[] args) {
		// TODO Auto-generated method stub

	}

}
package serverclient;

import java.net.InetSocketAddress;

import jakarta.websocket.HandshakeResponse;
import jakarta.websocket.server.HandshakeRequest;
import jakarta.websocket.server.ServerEndpointConfig;

public class ClientIpConfigurator
        extends ServerEndpointConfig.Configurator {

    @Override
    public void modifyHandshake(
            ServerEndpointConfig config,
            HandshakeRequest request,
            HandshakeResponse response) {

        /*
         Standard Jakarta WebSocket does not expose
         the TCP peer address directly in HandshakeRequest.

         We first check proxy headers. These are useful
         when Tomcat is behind a reverse proxy.
        */

        String ip = null;

        if (request.getHeaders()
                   .containsKey("X-Forwarded-For")) {

            ip = request.getHeaders()
                        .get("X-Forwarded-For")
                        .get(0)
                        .split(",")[0]
                        .trim();
        }

        else if (request.getHeaders()
                        .containsKey("X-Real-IP")) {

            ip = request.getHeaders()
                        .get("X-Real-IP")
                        .get(0);
        }


        if (ip != null) {

            config.getUserProperties()
                  .put("clientIp", ip);
        }
    }
}