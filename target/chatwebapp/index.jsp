<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>UI Chat Client</title>
  <style>
    :root {
      --bg: #0b1329;
      --panel: #1c2541;
      --accent: #4cc9f0;
      --text: #f8fafc;
      --muted: #64748b;
      --green: #3a5a40;
    }
    * { box-sizing: border-box; margin: 0; padding: 0; }
    body {
      font-family: 'Segoe UI', system-ui, sans-serif;
      background-color: var(--bg);
      color: var(--text);
      display: grid;
      place-items: center;
      min-height: 100vh;
      padding: 20px;
    }
    .chat-container {
      width: 100%;
      max-width: 550px;
      background: var(--panel);
      border-radius: 16px;
      padding: 24px;
      box-shadow: 0 10px 30px rgba(0,0,0,0.3);
      border: 1px solid rgba(255,255,255,0.05);
    }
    .header { margin-bottom: 20px; border-bottom: 1px solid rgba(255,255,255,0.1); padding-bottom: 12px; }
    .status-badge { font-size: 0.85rem; font-weight: bold; color: #ef4444; }
    #chatBox {
      height: 320px;
      background: rgba(0,0,0,0.2);
      border-radius: 8px;
      padding: 16px;
      overflow-y: auto;
      margin-bottom: 16px;
      display: flex;
      flex-direction: column;
      gap: 10px;
    }
    .msg { padding: 10px 14px; border-radius: 12px; max-width: 85%; width: fit-content; font-size: 0.95rem; line-height: 1.4; }
    .msg.incoming { background: #2b3a67; align-self: flex-start; border-bottom-left-radius: 2px; }
    .msg.system { background: rgba(234, 179, 8, 0.1); color: #fbbf24; border: 1px solid rgba(234, 179, 8, 0.2); align-self: center; font-size: 0.85rem; font-style: italic; }
    input, button {
      width: 100%; padding: 14px; border-radius: 8px; border: none; font-size: 1rem; outline: none;
    }
    input { background: #0f172a; color: #fff; margin-bottom: 12px; border: 1px solid rgba(255,255,255,0.1); }
    input:focus { border-color: var(--accent); }
    button { background: var(--accent); color: #0b1329; font-weight: bold; cursor: pointer; transition: opacity 0.2s; }
    button:hover { opacity: 0.9; }
    .hidden { display: none; }
  </style>
</head>
<body>
 
<div class="chat-container">
  <div class="header">
    <h2>UI Network Client</h2>
    <p>Connection: <span id="status">DISCONNECTED</span></p>
  </div>
 
  <div id="chatBox"></div>
 
  <div id="loginForm">
    <input type="text" id="usernameInput" placeholder="Enter your chat display name..." />
    <button id="joinBtn">Join Chat Room</button>
  </div>
 
  <div id="messageForm" class="hidden">
    <input type="text" id="msgInput" placeholder="Type a message to send to everyone..." />
    <button id="sendBtn">Send Message</button>
  </div>
</div>
 
<script>
  const status = document.getElementById("status");
  const chatBox = document.getElementById("chatBox");
  const loginForm = document.getElementById("loginForm");
  const messageForm = document.getElementById("messageForm");
  const usernameInput = document.getElementById("usernameInput");
  const msgInput = document.getElementById("msgInput");
  const joinBtn = document.getElementById("joinBtn");
  const sendBtn = document.getElementById("sendBtn");
 
  const protocol =
      window.location.protocol === "https:" ? "wss:" : "ws:";

  const ws = new WebSocket(
      protocol + "//" +
      window.location.host +
      "<%= request.getContextPath() %>/chat"
  ); 
  ws.onopen = () => {
    status.textContent = "CONNECTED";
    status.style.color = "#4ade80";
    addMessage("Connected to system core framework. Please register your nickname.", "system");
  };
 
  ws.onclose = () => {
    status.textContent = "OFFLINE";
    status.style.color = "#ef4444";
    addMessage("Connection to server closed down.", "system");
  };
 
  ws.onmessage = (event) => {
    try {
      const data = JSON.parse(event.data);
      if (data.type === "chat") {
        if (data.text.includes("joined the chat") || data.text.includes("left the chat")) {
          addMessage(data.text, "system");
        } else {
          addMessage(data.text, "incoming");
        }
      }
    } catch(e) {
      // Dynamic monitoring updates ignored on standard conversational views
    }
  };
 
  function addMessage(text, type) {
    const el = document.createElement("div");
    el.className = `msg ${type}`;
    el.textContent = text;
    chatBox.appendChild(el);
    chatBox.scrollTop = chatBox.scrollHeight;
  }
 
  joinBtn.addEventListener("click", () => {
    const name = usernameInput.value.trim();
    if(!name) return;
    ws.send("REGISTER_NAME:" + name);
    loginForm.classList.add("hidden");
    messageForm.classList.remove("hidden");
    msgInput.focus();
  });
 
  sendBtn.addEventListener("click", () => {
    const text = msgInput.value.trim();
    if(!text) return;
    ws.send(text);
    msgInput.value = "";
    msgInput.focus();
  });
 
  msgInput.addEventListener("keydown", (e) => { if(e.key === "Enter") sendBtn.click(); });
  usernameInput.addEventListener("keydown", (e) => { if(e.key === "Enter") joinBtn.click(); });
</script>
 
</body>
</html>
 