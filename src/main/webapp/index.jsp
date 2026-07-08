<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>

<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Group Chat</title>


<style>

* {
    box-sizing: border-box;
}

body {

    margin: 0;

    font-family:
        Arial,
        sans-serif;

    background:
        #e5ddd5;

    height:
        100vh;

    display:
        flex;

    justify-content:
        center;

    align-items:
        center;
}


.chat-container {

    width:
        95%;

    max-width:
        900px;

    height:
        90vh;

    background:
        white;

    display:
        flex;

    flex-direction:
        column;

    border-radius:
        12px;

    overflow:
        hidden;

    box-shadow:
        0 5px 25px
        rgba(0,0,0,0.2);
}


.header {

    background:
        #075e54;

    color:
        white;

    padding:
        18px 22px;

    display:
        flex;

    justify-content:
        space-between;

    align-items:
        center;
}


.header h2 {

    margin:
        0 0 5px 0;
}


.status {

    font-size:
        13px;
}


.online {

    color:
        #86efac;
}


.offline {

    color:
        #fecaca;
}


.login-screen {

    flex:
        1;

    display:
        flex;

    flex-direction:
        column;

    align-items:
        center;

    justify-content:
        center;

    padding:
        30px;

    background:
        #f0fdf4;
}


.login-screen input {

    width:
        100%;

    max-width:
        400px;

    padding:
        14px;

    border:
        1px solid #aaa;

    border-radius:
        8px;

    font-size:
        16px;

    margin-top:
        20px;
}


.login-screen button {

    margin-top:
        15px;

    width:
        100%;

    max-width:
        400px;

    padding:
        14px;

    background:
        #128c7e;

    border:
        none;

    color:
        white;

    border-radius:
        8px;

    font-size:
        16px;

    cursor:
        pointer;
}


.chat-screen {

    display:
        none;

    flex:
        1;

    flex-direction:
        column;

    min-height:
        0;
}


.messages {

    flex:
        1;

    overflow-y:
        auto;

    padding:
        20px;

    background:
        #efeae2;
}


.message {

    background:
        white;

    padding:
        10px 14px;

    margin-bottom:
        10px;

    border-radius:
        8px;

    max-width:
        75%;

    word-wrap:
        break-word;

    box-shadow:
        0 1px 2px
        rgba(0,0,0,0.1);
}


.message strong {

    color:
        #075e54;

    display:
        block;

    margin-bottom:
        4px;
}


.system-message {

    text-align:
        center;

    color:
        #666;

    font-size:
        13px;

    margin:
        12px 0;
}


.input-area {

    padding:
        12px;

    background:
        #f0f2f5;

    display:
        flex;

    gap:
        10px;
}


.input-area input {

    flex:
        1;

    padding:
        13px;

    border:
        none;

    border-radius:
        25px;

    outline:
        none;

    font-size:
        15px;
}


.input-area button {

    width:
        90px;

    border:
        none;

    border-radius:
        25px;

    background:
        #128c7e;

    color:
        white;

    font-weight:
        bold;

    cursor:
        pointer;
}


.connection-error {

    display:
        none;

    padding:
        12px;

    text-align:
        center;

    background:
        #fee2e2;

    color:
        #991b1b;
}

</style>

</head>


<body>


<div class="chat-container">


    <div class="header">

        <div>

            <h2>
                Group Chat
            </h2>

            <div id="userDisplay">
                Enter your username
            </div>

        </div>


        <div
            id="status"
            class="status offline">

            ● SERVER OFFLINE

        </div>

    </div>


    <div
        id="connectionError"
        class="connection-error">

        Cannot connect to chat server.

    </div>


    <div
        id="loginScreen"
        class="login-screen">


        <h2>
            Welcome to Group Chat
        </h2>


        <p>
            Enter your username to join
        </p>


        <input
            type="text"
            id="username"
            placeholder="Enter username"
            maxlength="30"
        >


        <button
            onclick="joinChat()">

            JOIN CHAT

        </button>

    </div>


    <div
        id="chatScreen"
        class="chat-screen">


        <div
            id="messages"
            class="messages">
        </div>


        <div class="input-area">


            <input
                type="text"
                id="messageInput"
                placeholder="Type a message..."
            >


            <button
                onclick="sendMessage()">

                SEND

            </button>


        </div>

    </div>

</div>


<script>


let socket;

let currentUsername = "";


/*
 * Build WebSocket URL automatically.
 *
 * If page is:
 *
 * http://192.168.1.168:8081/chatwebapp/
 *
 * WebSocket becomes:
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
    "Connecting to:",
    socketUrl
);


connectWebSocket();



function connectWebSocket() {


    socket =
        new WebSocket(
            socketUrl
        );


    socket.onopen =
        function() {


            console.log(
                "WebSocket connected"
            );


            document
                .getElementById(
                    "status"
                )
                .textContent =
                    "● SERVER ONLINE";


            document
                .getElementById(
                    "status"
                )
                .className =
                    "status online";


            document
                .getElementById(
                    "connectionError"
                )
                .style.display =
                    "none";
        };


    socket.onmessage =
        function(event) {


            console.log(
                "Received:",
                event.data
            );


            try {


                const data =
                    JSON.parse(
                        event.data
                    );


                if (
                    data.type === "chat"
                ) {


                    addChatMessage(
                        data.username,
                        data.text
                    );
                }


                if (
                    data.type === "system"
                ) {


                    addSystemMessage(
                        data.text
                    );
                }


            } catch(error) {


                console.error(
                    error
                );
            }
        };


    socket.onerror =
        function(error) {


            console.error(
                "WebSocket error",
                error
            );


            showOffline();
        };


    socket.onclose =
        function() {


            console.log(
                "WebSocket closed"
            );


            showOffline();
        };
}



function showOffline() {


    document
        .getElementById(
            "status"
        )
        .textContent =
            "● SERVER OFFLINE";


    document
        .getElementById(
            "status"
        )
        .className =
            "status offline";


    document
        .getElementById(
            "connectionError"
        )
        .style.display =
            "block";
}



function joinChat() {


    const usernameInput =

        document
            .getElementById(
                "username"
            );


    const username =

        usernameInput
            .value
            .trim();


    if (username === "") {


        alert(
            "Please enter a username"
        );


        return;
    }


    if (
        socket.readyState
        !== WebSocket.OPEN
    ) {


        alert(
            "Server is not connected"
        );


        return;
    }


    currentUsername =
        username;


    socket.send(

        "REGISTER_NAME:"

        + username

    );


    document
        .getElementById(
            "userDisplay"
        )
        .textContent =

            "Logged in as: "

            + username;


    document
        .getElementById(
            "loginScreen"
        )
        .style.display =
            "none";


    document
        .getElementById(
            "chatScreen"
        )
        .style.display =
            "flex";


    document
        .getElementById(
            "messageInput"
        )
        .focus();
}



function sendMessage() {


    const input =

        document
            .getElementById(
                "messageInput"
            );


    const message =

        input
            .value
            .trim();


    if (message === "") {

        return;
    }


    if (
        socket.readyState
        !== WebSocket.OPEN
    ) {


        alert(
            "Server connection lost"
        );


        return;
    }


    socket.send(
        message
    );


    input.value = "";

    input.focus();
}



function addChatMessage(
    username,
    text
) {


    const messages =

        document
            .getElementById(
                "messages"
            );


    const message =

        document.createElement(
            "div"
        );


    message.className =
        "message";


    const name =

        document.createElement(
            "strong"
        );


    name.textContent =
        username;


    const content =

        document.createElement(
            "span"
        );


    content.textContent =
        text;


    message.appendChild(
        name
    );


    message.appendChild(
        content
    );


    messages.appendChild(
        message
    );


    messages.scrollTop =
        messages.scrollHeight;
}



function addSystemMessage(
    text
) {


    const messages =

        document
            .getElementById(
                "messages"
            );


    const message =

        document.createElement(
            "div"
        );


    message.className =
        "system-message";


    message.textContent =
        text;


    messages.appendChild(
        message
    );


    messages.scrollTop =
        messages.scrollHeight;
}



document
    .getElementById(
        "messageInput"
    )
    .addEventListener(

        "keydown",

        function(event) {


            if (
                event.key === "Enter"
            ) {


                sendMessage();
            }
        }
    );



document
    .getElementById(
        "username"
    )
    .addEventListener(

        "keydown",

        function(event) {


            if (
                event.key === "Enter"
            ) {


                joinChat();
            }
        }
    );


</script>


</body>

</html>