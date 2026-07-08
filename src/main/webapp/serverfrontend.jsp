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


/* ================= HEADER ================= */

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

    color: #04251a;
}


.title p {

    margin-top: 6px;

    color: #164e3b;

    font-size: 14px;
}


/* ================= SERVER STATUS ================= */


.server-status {

    padding: 9px 16px;

    border-radius: 25px;

    font-weight: bold;

    display: inline-flex;

    align-items: center;

    gap: 10px;
}


.status-dot {

    width: 11px;

    height: 11px;

    border-radius: 50%;

    display: inline-block;
}


.status-connected {

    background: #16a34a;

    color: white;
}


.status-connected .status-dot {

    background: #86efac;

    box-shadow: 0 0 8px #86efac;
}


.status-disconnected {

    background: #dc2626;

    color: white;
}


.status-disconnected .status-dot {

    background: #fca5a5;

    box-shadow: 0 0 8px #fca5a5;
}


.status-connecting {

    background: #f59e0b;

    color: white;
}


.status-connecting .status-dot {

    background: #fde68a;

    box-shadow: 0 0 8px #fde68a;
}


/* ================= CONTAINER ================= */


.container {

    width: 90%;

    max-width: 1400px;

    margin: 35px auto;
}


/* ================= CARDS ================= */


.cards {

    display: grid;

    grid-template-columns: repeat(4, 1fr);

    gap: 20px;
}


.card {

    background: white;

    border: 1px solid #bbf7d0;

    border-radius: 14px;

    padding: 25px;

    box-shadow: 0 3px 10px rgba(0,0,0,0.04);
}


.card p {

    color: #164e3b;

    font-size: 14px;

    margin-bottom: 14px;
}


.card h2 {

    font-size: 32px;
}


.blue {

    color: #0ea5e9;
}


.green {

    color: #16a34a;
}


.purple {

    color: #9333ea;
}


.orange {

    color: #f59e0b;
}


/* ================= CLIENT PANEL ================= */


.clients-panel {

    background: white;

    border: 1px solid #bbf7d0;

    border-radius: 14px;

    margin-top: 30px;

    overflow: hidden;

    box-shadow: 0 4px 14px rgba(0,0,0,0.06);
}


.panel-header {

    padding: 25px;

    display: flex;

    justify-content: space-between;

    align-items: center;

    background: #14532d;

    color: white;
}


.panel-header h2 {

    color: white;
}


.panel-header p {

    color: #dcfce7;

    margin-top: 6px;

    font-size: 14px;
}


.live {

    color: #86efac;

    font-size: 14px;

    font-weight: bold;
}


/* ================= TABLE ================= */


table {

    width: 100%;

    border-collapse: collapse;

    background: white;
}


th {

    padding: 16px 20px;

    text-align: left;

    background: #16a34a;

    color: white;

    font-size: 12px;

    font-weight: bold;

    letter-spacing: 0.3px;
}


td {

    padding: 18px 20px;

    color: #16352a;

    background: white;

    border-bottom: 1px solid #d7eee3;

    font-size: 14px;
}


tbody tr:nth-child(even) td {

    background: #f0fdf4;
}


tbody tr:hover td {

    background: #dcfce7;
}


/* ================= USER ================= */


.user {

    display: flex;

    align-items: center;

    gap: 12px;
}


.avatar {

    width: 40px;

    height: 40px;

    min-width: 40px;

    border-radius: 50%;

    background: #16a34a;

    color: white;

    display: flex;

    align-items: center;

    justify-content: center;

    font-weight: bold;

    font-size: 16px;
}


.user strong {

    color: #16352a;

    font-weight: 600;
}


/* ================= ONLINE STATUS ================= */


.online {

    display: inline-flex;

    align-items: center;

    gap: 7px;

    color: #15803d;

    font-weight: bold;

    font-size: 13px;
}


.dot {

    width: 9px;

    height: 9px;

    background: #22c55e;

    border-radius: 50%;

    box-shadow: 0 0 6px #22c55e;
}


/* ================= FOOTER ================= */


footer {

    text-align: center;

    color: #164e3b;

    padding: 30px;

    font-size: 13px;
}


/* ================= RESPONSIVE ================= */


@media (max-width: 1000px) {

    .cards {

        grid-template-columns: repeat(2, 1fr);
    }


    .clients-panel {

        overflow-x: auto;
    }


    table {

        min-width: 900px;
    }

}


@media (max-width: 600px) {

    .cards {

        grid-template-columns: 1fr;
    }


    header {

        flex-direction: column;

        gap: 18px;

        align-items: flex-start;
    }

}

</style>

</head>


<body>


<!-- ================= HEADER ================= -->


<header>


<div class="title">

    <h1>
        Chat Server Dashboard
    </h1>

    <p>
        Multi-client WebSocket connection monitoring system
    </p>

</div>



<div
    class="server-status status-connecting"
    id="serverStatus">


    <span class="status-dot"></span>


    <span class="status-text">

        CONNECTING...

    </span>


</div>


</header>



<!-- ================= MAIN CONTAINER ================= -->


<div class="container">


<!-- ================= CARDS ================= -->


<div class="cards">


    <div class="card">

        <p>
            ACTIVE CLIENTS
        </p>

        <h2
            class="blue"
            id="activeCount">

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

        <h2
            class="green"
            id="availableSlots">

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



<!-- ================= CLIENT TABLE ================= -->


<div class="clients-panel">


<div class="panel-header">


    <div>

        <h2>
            Currently Active Clients
        </h2>

        <p>
            Connected WebSocket clients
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
        CONNECTED AT
    </th>

    <th>
        STATUS
    </th>

</tr>


</thead>



<tbody id="clientTable">


<!-- CLIENT DATA WILL BE ADDED HERE -->


</tbody>


</table>


</div>


</div>



<!-- ================= FOOTER ================= -->


<footer>

Multi-Client WebSocket Server Monitoring Dashboard

</footer>



<!-- ================= JAVASCRIPT ================= -->


<script>


const MAX_CLIENTS = 10;



/*
Create WebSocket address automatically.

Example:

ws://localhost:8081/chatwebapp/chat

or

ws://192.168.1.170:8081/chatwebapp/chat
*/


const protocol =

    window.location.protocol === "https:"

        ? "wss:"

        : "ws:";



const ws = new WebSocket(

    protocol +

    "//" +

    window.location.host +

    "<%= request.getContextPath() %>/chat"

);



/* ================= SERVER STATUS ================= */


function setServerStatus(state) {


    const element =

        document.getElementById(
            "serverStatus"
        );


    element.classList.remove(

        "status-connected",

        "status-disconnected",

        "status-connecting"

    );



    if (state === "connected") {


        element.classList.add(

            "status-connected"

        );


        element.querySelector(

            ".status-text"

        ).textContent =

            "CONNECTED";

    }



    else if (state === "disconnected") {


        element.classList.add(

            "status-disconnected"

        );


        element.querySelector(

            ".status-text"

        ).textContent =

            "DISCONNECTED";

    }



    else {


        element.classList.add(

            "status-connecting"

        );


        element.querySelector(

            ".status-text"

        ).textContent =

            "CONNECTING...";

    }

}



/* ================= DISPLAY CLIENTS ================= */


function displayClients(clients) {


    const table =

        document.getElementById(
            "clientTable"
        );


    /*
    Remove old table rows
    */


    table.innerHTML = "";



    /*
    Loop through all clients
    */


    clients.forEach(function(client) {


        console.log(
            "Client received:",
            client
        );



        /* CREATE ROW */


        const row =

            document.createElement(
                "tr"
            );



        /* ================= CLIENT NAME ================= */


        const nameCell =

            document.createElement(
                "td"
            );



        const userBox =

            document.createElement(
                "div"
            );


        userBox.className = "user";



        const avatar =

            document.createElement(
                "div"
            );


        avatar.className = "avatar";



        avatar.textContent =

            client.username

                ? client.username
                    .charAt(0)
                    .toUpperCase()

                : "?";



        const name =

            document.createElement(
                "strong"
            );



        name.textContent =

            client.username || "Unknown";



        userBox.appendChild(
            avatar
        );


        userBox.appendChild(
            name
        );


        nameCell.appendChild(
            userBox
        );



        /* ================= USERNAME ================= */


        const usernameCell =

            document.createElement(
                "td"
            );


        usernameCell.textContent =

            client.username || "Unknown";



        /* ================= CLIENT ID ================= */


        const idCell =

            document.createElement(
                "td"
            );


        idCell.textContent =

            client.clientId || "-";



        /* ================= CONNECTION ================= */


        const connectionCell =

            document.createElement(
                "td"
            );


        connectionCell.textContent =

            "Browser Client";



        /* ================= PROTOCOL ================= */


        const protocolCell =

            document.createElement(
                "td"
            );


        protocolCell.textContent =

            "WebSocket";



        /* ================= CONNECTED TIME ================= */


        const connectedCell =

            document.createElement(
                "td"
            );


        connectedCell.textContent =

            "Connected";



        /* ================= STATUS ================= */


        const statusCell =

            document.createElement(
                "td"
            );


        statusCell.innerHTML =

            '<span class="online">' +

            '<span class="dot"></span>' +

            'ONLINE' +

            '</span>';



        /* ================= ADD CELLS TO ROW ================= */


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
            connectedCell
        );


        row.appendChild(
            statusCell
        );



        /* ================= ADD ROW TO TABLE ================= */


        table.appendChild(
            row
        );


    });



    /* ================= UPDATE ACTIVE COUNT ================= */


    document.getElementById(

        "activeCount"

    ).textContent =

        clients.length;



    /* ================= UPDATE AVAILABLE SLOTS ================= */


    document.getElementById(

        "availableSlots"

    ).textContent =

        Math.max(

            0,

            MAX_CLIENTS -

            clients.length

        );

}



/* ================= INITIAL STATUS ================= */


setServerStatus(
    "connecting"
);



/* ================= WEBSOCKET OPEN ================= */


ws.onopen = function() {


    console.log(

        "Dashboard connected to server"

    );


    setServerStatus(

        "connected"

    );



    /*
    Tell Java server that this
    WebSocket is the dashboard.
    */


    ws.send(

        "REGISTER_DASHBOARD"

    );

};



/* ================= RECEIVE SERVER DATA ================= */


ws.onmessage = function(event) {


    console.log(

        "Server message:",

        event.data

    );


    try {


        const data =

            JSON.parse(
                event.data
            );



        if (data.type === "clients") {


            console.log(

                "Client list:",

                data.clients

            );


            displayClients(

                data.clients

            );

        }


    }


    catch(error) {


        console.error(

            "JSON Error:",

            error

        );

    }

};



/* ================= WEBSOCKET ERROR ================= */


ws.onerror = function(error) {


    console.error(

        "WebSocket error:",

        error

    );


    setServerStatus(

        "disconnected"

    );

};



/* ================= WEBSOCKET CLOSE ================= */


ws.onclose = function() {


    console.log(

        "Dashboard WebSocket closed"

    );


    setServerStatus(

        "disconnected"

    );

};


</script>


</body>

</html>