<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Chat Server Dashboard</title>


    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }


        body {
            font-family: Arial, sans-serif;
            background: #ecfdf5;
            color: #16352a;
            min-height: 100vh;
        }


        header {
            background: #bbf7d0;
            padding: 22px 6%;

            display: flex;
            justify-content: space-between;
            align-items: center;

            border-bottom: 1px solid #a7f3d0;
        }


        .title h1 {
            font-size: 26px;
            color: #052e16;
        }


        .title p {
            margin-top: 6px;
            color: #166534;
            font-size: 14px;
        }


        .server-status {

            padding: 10px 18px;

            border-radius: 25px;

            font-weight: bold;

            display: flex;

            align-items: center;

            gap: 8px;
        }


        .status-dot {

            width: 10px;

            height: 10px;

            border-radius: 50%;
        }


        .status-connected {

            background: #16a34a;

            color: white;
        }


        .status-connected .status-dot {

            background: #86efac;
        }


        .status-disconnected {

            background: #dc2626;

            color: white;
        }


        .status-disconnected .status-dot {

            background: #fecaca;
        }


        .status-connecting {

            background: #f59e0b;

            color: white;
        }


        .status-connecting .status-dot {

            background: #fde68a;
        }


        .container {

            width: 92%;

            max-width: 1400px;

            margin: 35px auto;
        }


        .cards {

            display: grid;

            grid-template-columns:
                repeat(4, 1fr);

            gap: 20px;
        }


        .card {

            background: white;

            border: 1px solid #bbf7d0;

            border-radius: 14px;

            padding: 25px;

            box-shadow:
                0 3px 10px
                rgba(0,0,0,0.05);
        }


        .card p {

            color: #166534;

            font-size: 14px;

            margin-bottom: 12px;
        }


        .card h2 {

            font-size: 32px;
        }


        .blue {
            color: #0284c7;
        }


        .purple {
            color: #9333ea;
        }


        .green {
            color: #16a34a;
        }


        .orange {
            color: #ea580c;
        }


        .clients-panel {

            margin-top: 30px;

            background: white;

            border-radius: 14px;

            overflow: hidden;

            border: 1px solid #bbf7d0;

            box-shadow:
                0 4px 14px
                rgba(0,0,0,0.06);
        }


        .panel-header {

            padding: 24px;

            background: #14532d;

            color: white;

            display: flex;

            justify-content: space-between;

            align-items: center;
        }


        .panel-header p {

            margin-top: 6px;

            color: #bbf7d0;

            font-size: 14px;
        }


        .live {

            color: #86efac;

            font-weight: bold;

            font-size: 14px;
        }


        table {

            width: 100%;

            border-collapse: collapse;
        }


        th {

            padding: 16px;

            text-align: left;

            background: #16a34a;

            color: white;

            font-size: 12px;
        }


        td {

            padding: 17px 16px;

            color: #16352a;

            border-bottom:
                1px solid #dcfce7;
        }


        tbody tr:nth-child(even) td {

            background: #f0fdf4;
        }


        tbody tr:hover td {

            background: #dcfce7;
        }


        .user {

            display: flex;

            align-items: center;

            gap: 10px;
        }


        .avatar {

            width: 40px;

            height: 40px;

            border-radius: 50%;

            background: #16a34a;

            color: white;

            display: flex;

            align-items: center;

            justify-content: center;

            font-weight: bold;
        }


        .online {

            color: #15803d;

            font-weight: bold;

            display: flex;

            align-items: center;

            gap: 6px;
        }


        .dot {

            width: 9px;

            height: 9px;

            background: #22c55e;

            border-radius: 50%;
        }


        .empty-row td {

            text-align: center;

            padding: 35px;

            color: #64748b;
        }


        footer {

            text-align: center;

            padding: 30px;

            color: #166534;
        }


        @media (max-width: 900px) {


            .cards {

                grid-template-columns:
                    repeat(2, 1fr);
            }


            .clients-panel {

                overflow-x: auto;
            }


            table {

                min-width: 750px;
            }

        }


        @media (max-width: 600px) {


            .cards {

                grid-template-columns: 1fr;
            }


            header {

                flex-direction: column;

                align-items: flex-start;

                gap: 15px;
            }

        }

    </style>

</head>


<body>


<header>


    <div class="title">


        <h1>
            Chat Server Dashboard
        </h1>


        <p>
            Multi-client WebSocket monitoring system
        </p>


    </div>


    <div id="serverStatus"
         class="server-status status-connecting">


        <span class="status-dot"></span>


        <span class="status-text">

            CONNECTING...

        </span>


    </div>


</header>



<div class="container">


    <div class="cards">


        <div class="card">


            <p>
                ACTIVE CLIENTS
            </p>


            <h2 id="activeCount"
                class="blue">

                0

            </h2>


        </div>



        <div class="card">


            <p>
                MAX CLIENTS
            </p>


            <h2 class="purple">

                10

            </h2>


        </div>



        <div class="card">


            <p>
                AVAILABLE SLOTS
            </p>


            <h2 id="availableSlots"
                class="green">

                10

            </h2>


        </div>



        <div class="card">


            <p>
                SERVER PORT
            </p>


            <h2 class="orange">

                8081

            </h2>


        </div>


    </div>



    <div class="clients-panel">


        <div class="panel-header">


            <div>


                <h2>

                    Currently Active Clients

                </h2>


                <p>

                    Connected WebSocket chat clients

                </p>


            </div>


            <div class="live">

                ● LIVE CONNECTIONS

            </div>


        </div>



        <table>


            <thead>


                <tr>


                    <th>
                        CLIENT NAME
                    </th>


                    <th>
                        USERNAME
                    </th>


                    <th>
                        CLIENT ID
                    </th>


                    <th>
                        CONNECTION
                    </th>


                    <th>
                        PROTOCOL
                    </th>


                    <th>
                        STATUS
                    </th>


                </tr>


            </thead>



            <tbody id="clientTable">


                <tr class="empty-row">


                    <td colspan="6">

                        No clients connected

                    </td>


                </tr>


            </tbody>


        </table>


    </div>


</div>



<footer>

    Multi-Client WebSocket Server Monitoring Dashboard

</footer>



<script>


    const MAX_CLIENTS = 10;



    /*
     * IMPORTANT:
     *
     * No localhost is hardcoded here.
     *
     * Example:
     *
     * Page:
     *
     * http://192.168.1.168:8081/chatwebapp/serverfrontend.jsp
     *
     * WebSocket:
     *
     * ws://192.168.1.168:8081/chatwebapp/chat
     */


    const wsProtocol =

        window.location.protocol === "https:"

            ? "wss:"

            : "ws:";



    const socketUrl =

        wsProtocol

        + "//"

        + window.location.host

        + "<%= request.getContextPath() %>/chat";



    console.log(

        "Dashboard connecting to:",

        socketUrl

    );



    const ws =

        new WebSocket(

            socketUrl

        );



    /*
     * Change server status
     */


    function setServerStatus(state) {


        const statusElement =

            document.getElementById(

                "serverStatus"

            );



        statusElement.classList.remove(

            "status-connected",

            "status-disconnected",

            "status-connecting"

        );



        if (state === "connected") {


            statusElement.classList.add(

                "status-connected"

            );


            statusElement

                .querySelector(

                    ".status-text"

                )

                .textContent =

                    "CONNECTED";

        }


        else if (state === "disconnected") {


            statusElement.classList.add(

                "status-disconnected"

            );


            statusElement

                .querySelector(

                    ".status-text"

                )

                .textContent =

                    "DISCONNECTED";

        }


        else {


            statusElement.classList.add(

                "status-connecting"

            );


            statusElement

                .querySelector(

                    ".status-text"

                )

                .textContent =

                    "CONNECTING...";

        }

    }



    /*
     * Display clients in table
     */


    function displayClients(clients) {


        const table =

            document.getElementById(

                "clientTable"

            );



        table.innerHTML = "";



        /*
         * No clients
         */


        if (!clients || clients.length === 0) {


            const row =

                document.createElement(

                    "tr"

                );


            row.className =

                "empty-row";



            const cell =

                document.createElement(

                    "td"

                );


            cell.colSpan = 6;


            cell.textContent =

                "No clients connected";



            row.appendChild(cell);


            table.appendChild(row);



            document

                .getElementById(

                    "activeCount"

                )

                .textContent = 0;



            document

                .getElementById(

                    "availableSlots"

                )

                .textContent =

                    MAX_CLIENTS;



            return;

        }



        /*
         * Create one row for each client
         */


        clients.forEach(

            function(client) {


                const username =

                    client.username

                    || "Unknown";



                const clientId =

                    client.clientId

                    || "-";



                const row =

                    document.createElement(

                        "tr"

                    );



                /*
                 * CLIENT NAME
                 */


                const nameCell =

                    document.createElement(

                        "td"

                    );



                const userBox =

                    document.createElement(

                        "div"

                    );


                userBox.className =

                    "user";



                const avatar =

                    document.createElement(

                        "div"

                    );


                avatar.className =

                    "avatar";


                avatar.textContent =

                    username

                        .charAt(0)

                        .toUpperCase();



                const name =

                    document.createElement(

                        "strong"

                    );


                name.textContent =

                    username;



                userBox.appendChild(

                    avatar

                );


                userBox.appendChild(

                    name

                );


                nameCell.appendChild(

                    userBox

                );



                /*
                 * USERNAME
                 */


                const usernameCell =

                    document.createElement(

                        "td"

                    );


                usernameCell.textContent =

                    username;



                /*
                 * CLIENT ID
                 */


                const idCell =

                    document.createElement(

                        "td"

                    );


                idCell.textContent =

                    clientId;



                /*
                 * CONNECTION
                 */


                const connectionCell =

                    document.createElement(

                        "td"

                    );


                connectionCell.textContent =

                    "Browser Client";



                /*
                 * PROTOCOL
                 */


                const protocolCell =

                    document.createElement(

                        "td"

                    );


                protocolCell.textContent =

                    "WebSocket";



                /*
                 * STATUS
                 */


                const statusCell =

                    document.createElement(

                        "td"

                    );



                const onlineStatus =

                    document.createElement(

                        "span"

                    );


                onlineStatus.className =

                    "online";



                const onlineDot =

                    document.createElement(

                        "span"

                    );


                onlineDot.className =

                    "dot";



                onlineStatus.appendChild(

                    onlineDot

                );



                onlineStatus.appendChild(

                    document.createTextNode(

                        "ONLINE"

                    )

                );



                statusCell.appendChild(

                    onlineStatus

                );



                /*
                 * Add cells to row
                 */


                row.appendChild(

                    nameCell

                );


                row.appendChild(

                    usernameCell

                );


                row.appendChild(

                    idCell

                );


                row.appendChild(

                    connectionCell

                );


                row.appendChild(

                    protocolCell

                );


                row.appendChild(

                    statusCell

                );



                /*
                 * Add row to table
                 */


                table.appendChild(

                    row

                );

            }

        );



        /*
         * Update cards
         */


        document

            .getElementById(

                "activeCount"

            )

            .textContent =

                clients.length;



        document

            .getElementById(

                "availableSlots"

            )

            .textContent =

                Math.max(

                    0,

                    MAX_CLIENTS

                    - clients.length

                );

    }



    /*
     * WebSocket connected
     */


    ws.onopen = function() {


        console.log(

            "Dashboard connected"

        );


        setServerStatus(

            "connected"

        );


        /*
         * Register this connection
         * as dashboard.
         */


        ws.send(

            "REGISTER_DASHBOARD"

        );

    };



    /*
     * Receive server data
     */


    ws.onmessage = function(event) {


        console.log(

            "Dashboard received:",

            event.data

        );



        try {


            const data =

                JSON.parse(

                    event.data

                );



            if (

                data.type === "clients"

            ) {


                displayClients(

                    data.clients

                );

            }


        }


        catch(error) {


            console.error(

                "JSON error:",

                error

            );

        }

    };



    /*
     * WebSocket error
     */


    ws.onerror = function(error) {


        console.error(

            "Dashboard WebSocket error:",

            error

        );


        setServerStatus(

            "disconnected"

        );

    };



    /*
     * WebSocket disconnected
     */


    ws.onclose = function() {


        console.log(

            "Dashboard disconnected"

        );


        setServerStatus(

            "disconnected"

        );

    };


</script>


</body>

</html>