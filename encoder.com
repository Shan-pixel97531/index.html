<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
<title>Him4.dev - 120FPS Encoder</title>
<style>
*{box-sizing:border-box;-webkit-tap-highlight-color:transparent}
body{margin:0;font-family:-apple-system,BlinkMacSystemFont,"SF Pro Display",sans-serif;color:#e8e8e8;background:#0a0a0a;overflow-x:hidden}
.bg{position:fixed;inset:0;z-index:-2;background:#0a0a0a;overflow:hidden}
.bg::before{content:"";position:absolute;inset:-50%;background:conic-gradient(from 0deg, #0a0a0a, #1a1a1a, #2a2a2a, #0a0a0a, #1a1a1a);animation:spin 25s linear infinite;opacity:0.6}
.bg::after{content:"";position:absolute;inset:0;background:radial-gradient(circle at 50% 50%, transparent 0%, rgba(0,0,0,0.8) 100%)}
@keyframes spin{to{transform:rotate(360deg)}}
.liquid{position:fixed;inset:0;z-index:-1;overflow:hidden;pointer-events:none}
.blob{position:absolute;border-radius:50%;filter:blur(70px);opacity:0.55}
.blob1{width:420px;height:420px;background:radial-gradient(circle, #8a8a8a 0%, transparent 70%);top:-100px;left:-100px;animation:liquid1 12s ease-in-out infinite}
.blob2{width:380px;height:380px;background:radial-gradient(circle, #3a3a3a 0%, transparent 70%);top:30%;right:-120px;animation:liquid2 14s ease-in-out infinite}
.blob3{width:500px;height:500px;background:radial-gradient(circle, #555555 0%, transparent 70%);bottom:-150px;left:20%;animation:liquid1 16s ease-in-out infinite reverse}
.blob4{width:200px;height:200px;background:radial-gradient(circle, #a8a8a8 0%, transparent 70%);top:55%;left:10%;animation:liquid2 10s ease-in-out infinite}
@keyframes liquid1{0%,100%{transform:translate(0,0) scale(1) rotate(0deg);border-radius:50% 60% 55% 45%}33%{transform:translate(40px,-50px) scale(1.15) rotate(20deg);border-radius:60% 40% 50% 60%}66%{transform:translate(-30px,30px) scale(0.9) rotate(-15deg);border-radius:45% 55% 60% 40%}}
@keyframes liquid2{0%,100%{transform:translate(0,0) scale(1);border-radius:60% 50% 40% 55%}50%{transform:translate(-50px,40px) scale(1.2);border-radius:40% 60% 55% 45%}}
.shine{position:fixed;top:0;left:-100%;width:50%;height:100%;background:linear-gradient(90deg,transparent,rgba(255,255,255,0.06),transparent);z-index:0;pointer-events:none;animation:shine 6s ease-in-out infinite}
@keyframes shine{0%{left:-100%}60%,100%{left:200%}}
.glass{background:linear-gradient(135deg, rgba(255,255,255,0.14) 0%, rgba(255,255,255,0.05) 40%, rgba(0,0,0,0.2) 100%);backdrop-filter:blur(30px) saturate(160%);-webkit-backdrop-filter:blur(30px) saturate(160%);border:1px solid rgba(255,255,255,0.22);border-radius:30px;box-shadow:0 25px 60px rgba(0,0,0,0.6), inset 0 1px 0 rgba(255,255,255,0.35);position:relative;overflow:hidden}
.page{display:none;padding:18px;padding-bottom:120px;max-width:520px;margin:auto;min-height:100vh;animation:fade .5s ease;position:relative;z-index:1}
.page.active{display:block}
@keyframes fade{from{opacity:0;transform:translateY(20px)}to{opacity:1;transform:translateY(0)}}
.top{display:flex;justify-content:space-between;align-items:center;padding:10px 4px}
.logo{font-weight:900;font-size:22px;color:#fff;cursor:pointer;user-select:none}
.logo span{background:linear-gradient(90deg,#fff,#888);-webkit-background-clip:text;-webkit-text-fill-color:transparent}
.pill{font-size:11px;letter-spacing:1px;background:rgba(255,255,255,0.1);padding:7px 13px;border-radius:20px;border:1px solid rgba(255,255,255,0.25);backdrop-filter:blur(15px);text-transform:uppercase}
.hero{text-align:center;padding:38px 10px 20px}
.hero h1{font-size:56px;line-height:0.92;margin:12px 0;letter-spacing:-2.5px;color:#fff}
.hero h1 i{font-style:normal;background:linear-gradient(90deg,#ffffff,#a0a0a0,#ffffff);background-size:200% auto;-webkit-background-clip:text;-webkit-text-fill-color:transparent;animation:textShine 3s linear infinite}
@keyframes textShine{to{background-position:200% center}}
.hero p{opacity:0.8;font-size:15px;line-height:1.6;color:#c8c8c8}
.bigBtn{width:100%;padding:18px;border:1px solid rgba(255,255,255,0.4);border-radius:20px;font-size:18px;font-weight:800;color:#000;background:linear-gradient(135deg,#e0e0e0 0%, #9a9a9a 50%, #d0d0d0 100%);background-size:200% auto;margin-top:10px;cursor:pointer;animation:btnGlow 3s ease-in-out infinite}
.bigBtn:active{transform:scale(0.97)}
@keyframes btnGlow{0%,100%{background-position:0% center}50%{background-position:100% center}}
.goldBtn{width:100%;padding:18px;border-radius:20px;font-size:18px;font-weight:900;color:#000;background:linear-gradient(135deg,#fff8d0,#ffd700,#fff);border:1px solid #ffd700;margin-top:10px;cursor:pointer;display:block;text-align:center;text-decoration:none}
.ghostBtn{width:100%;padding:16px;border-radius:20px;font-size:16px;font-weight:700;color:#fff;background:rgba(255,255,255,0.08);border:1px solid rgba(255,255,255,0.25);backdrop-filter:blur(20px);margin-top:10px;cursor:pointer}
.features{display:grid;grid-template-columns:1fr 1fr;gap:12px;margin:20px 0}
.feat{padding:18px;text-align:left}
.feat b{font-size:15px;display:block;color:#fff}
.feat small{opacity:0.7;line-height:1.4;display:block;margin-top:5px;color:#b8b8b8;font-size:12px}
.feat .icon{width:38px;height:38px;border-radius:12px;background:linear-gradient(135deg,#444,#111);display:flex;align-items:center;justify-content:center;font-size:16px;font-weight:900;margin-bottom:10px;border:1px solid rgba(255,255,255,0.2)}
input,select,textarea{width:100%;padding:15px;margin:8px 0;border-radius:16px;background:rgba(0,0,0,0.35);color:#fff;border:1px solid rgba(255,255,255,0.22);backdrop-filter:blur(20px);font-size:15px;outline:none;font-family:inherit}
select option{color:#000}
video{width:100%;border-radius:18px;margin-top:12px;background:#000;display:none;border:1px solid rgba(255,255,255,0.15)}
#log{background:rgba(0,0,0,0.45);padding:12px;font-size:12px;text-align:left;height:90px;overflow:auto;border-radius:14px;border:1px solid rgba(255,255,255,0.15);margin-top:10px;color:#d0d0d0}
.footer{text-align:center;opacity:0.9;font-size:12px;padding:22px;padding-bottom:90px}
.uploadBox{border:2px dashed rgba(255,255,255,0.35);border-radius:20px;padding:24px;text-align:center;margin:10px 0;background:rgba(255,255,255,0.03)}
.progress{height:4px;background:rgba(255,255,255,0.12);border-radius:10px;overflow:hidden;margin:12px 0;display:none}
.progress div{height:100%;width:40%;background:linear-gradient(90deg,#fff,#888);border-radius:10px;animation:load 1.2s ease-in-out infinite}
@keyframes load{0%{transform:translateX(-100%)}100%{transform:translateX(300%)}}
.devImg{width:150px;height:180px;object-fit:cover;object-position:center 30%;border-radius:18px;border:1px solid rgba(255,255,255,0.25);display:block;margin:0 auto}
.devTag{display:inline-block;background:linear-gradient(135deg,#fff,#888);color:#000;font-size:11px;font-weight:900;letter-spacing:1px;padding:6px 12px;border-radius:20px;margin-top:14px}
.socialRow{display:flex;gap:10px;margin-top:14px}
.socialBtn{flex:1;text-align:center;padding:12px;border-radius:14px;background:rgba(255,255,255,0.1);border:1px solid rgba(255,255,255,0.2);color:#fff;text-decoration:none;font-size:13px;font-weight:700}
.tabBar{position:fixed;bottom:14px;left:50%;transform:translateX(-50%);display:flex;gap:4px;background:rgba(20,20,20,0.9);backdrop-filter:blur(25px);border:1px solid rgba(255,255,255,0.25);padding:6px;border-radius:30px;z-index:10;max-width:96vw;overflow:auto}
.tabBar button{border:none;padding:11px 14px;border-radius:20px;background:transparent;color:#aaa;font-weight:700;font-size:12px;white-space:nowrap;flex-shrink:0}
.tabBar button.active{background:#fff;color:#000}
.premiumBadge{background:linear-gradient(135deg,#fff8d0,#ffd700);color:#000;font-size:10px;font-weight:900;padding:4px 9px;border-radius:20px;letter-spacing:0.5px}
.freeBadge{background:rgba(255,255,255,0.15);color:#fff;font-size:10px;font-weight:900;padding:4px 9px;border-radius:20px;letter-spacing:0.5px}
.modal{position:fixed;inset:0;background:rgba(0,0,0,0.75);backdrop-filter:blur(10px);z-index:100;display:none;align-items:center;justify-content:center;padding:20px}
.modal.show{display:flex}
.trialBar{height:8px;background:rgba(255,255,255,0.15);border-radius:20px;overflow:hidden;margin:10px 0}
.trialBar div{height:100%;background:linear-gradient(90deg,#fff,#ffd700);transition:0.3s}
.copyBox{display:flex;gap:8px;align-items:center;background:rgba(0,0,0,0.4);border:1px solid rgba(255,255,255,0.2);padding:10px 12px;border-radius:12px;margin:6px 0}
.copyBox b{flex:1;font-size:14px;letter-spacing:0.5px;word-break:break-all}
.copyBtn{background:#fff;color:#000;border:none;padding:7px 12px;border-radius:10px;font-weight:800;font-size:12px;white-space:nowrap}
.adminRow{display:flex;justify-content:space-between;align-items:center;background:rgba(0,0,0,0.3);border:1px solid rgba(255,255,255,0.15);padding:10px 12px;border-radius:12px;margin:6px 0;font-size:12px;text-align:left}
.bottomLinks{display:flex;gap:10px;justify-content:center;flex-wrap:wrap;margin-top:12px}
.bottomLinks a{color:#fff;text-decoration:none;font-size:12px;font-weight:700;background:rgba(255,255,255,0.1);border:1px solid rgba(255,255,255,0.2);padding:9px 14px;border-radius:20px}
</style>
</head>
<body>
<div class="bg"></div>
<div class="liquid"><div class="blob blob1"></div><div class="blob blob2"></div><div class="blob blob3"></div><div class="blob blob4"></div></div>
<div class="shine"></div>

<div id="page1" class="page active">
<div class="top"><div class="logo" onclick="secretAdminTap()">Him4<span>.dev</span></div><div style="display:flex;gap:6px;align-items:center"><span class="pill" id="userPill">Guest</span><button onclick="openLogin()" style="background:#fff;color:#000;border:none;padding:8px 14px;border-radius:20px;font-weight:800;font-size:12px" id="loginBtnTop">Login</button></div></div>
<div class="hero">
<div class="pill" style="display:inline-block">60FPS FREE - 120FPS PREMIUM</div>
<h1>120FPS<br><i>ENCODER</i><br>PRO</h1>
<p>Upload in true 120FPS. No quality loss.<br>Liquid glass. Built for creators.</p>
</div>
<div class="glass" style="padding:20px">
<div style="display:flex;justify-content:space-between;align-items:center"><b style="font-size:16px">Choose Your Plan</b><span class="pill" id="planPill">FREE PLAN</span></div>
<div style="display:flex;gap:10px;margin-top:14px">
<div style="flex:1;background:rgba(0,0,0,0.3);border:1px solid rgba(255,255,255,0.15);border-radius:16px;padding:14px;text-align:left"><span class="freeBadge">FREE</span><h3 style="margin:10px 0 4px">60FPS</h3><div style="font-size:12px;color:#b8b8b8;line-height:1.6">Unlimited<br>Safe Mode<br>No login needed</div><div style="font-weight:900;margin-top:8px">Free Forever</div></div>
<div style="flex:1;background:rgba(255,215,0,0.1);border:1px solid #ffd700;border-radius:16px;padding:14px;text-align:left"><span class="premiumBadge">PREMIUM</span><h3 style="margin:10px 0 4px">120FPS</h3><div style="font-size:12px;color:#b8b8b8;line-height:1.6">Ultra Smooth<br>Direct Upload<br>5 Free Tries</div><div style="font-weight:900;margin-top:8px">Rs. 1500 / Month</div></div>
</div>
<div id="trialBox" style="margin-top:14px;text-align:left;display:none"><div style="font-size:12px;display:flex;justify-content:space-between"><span>Your Free 120FPS Tries</span><b id="trialText">5 / 5 Left</b></div><div class="trialBar"><div id="trialFill" style="width:100%"></div></div><div style="font-size:11px;color:#b8b8b8">Login to get 5 free 120FPS encodes. After that, upgrade to Premium.</div></div>
<button class="goldBtn" onclick="openPremium()">Unlock Premium - Rs. 1500</button>
<button class="ghostBtn" onclick="openLogin()">Login To Get 5 Free Tries</button>
</div>
<div class="features">
<div class="glass feat"><div class="icon">120</div><b>120FPS <span class="premiumBadge">PREMIUM</span></b><small>Real 120 frames per second encoding</small></div>
<div class="glass feat"><div class="icon">60</div><b>60FPS <span class="freeBadge">FREE</span></b><small>Safe mode, unlimited free</small></div>
<div class="glass feat"><div class="icon">4K</div><b>4K Ready</b><small>1080x1920 TikTok vertical format</small></div>
<div class="glass feat"><div class="icon">PRV</div><b>Private</b><small>Video never leaves your phone</small></div>
</div>
<button class="bigBtn" onclick="showPage(2)">Start Encoding</button>
<button class="ghostBtn" onclick="showPage(3)">Connect TikTok</button>
<div class="glass" style="padding:16px;margin-top:20px;text-align:center">
<div style="font-size:11px;letter-spacing:2px;opacity:0.6;font-weight:800">MEET THE DEVELOPER</div>
<div style="margin-top:12px"><img src="him.jpg" class="devImg" alt="Him4 Developer"></div>
<div class="devTag">DEVELOPER AND EDITOR</div>
<h3 style="margin:10px 0 4px;font-size:24px">Him4</h3>
<div style="font-size:13px;color:#b8b8b8;line-height:1.7;text-align:left">I am Him4, the developer and editor behind Him4.dev. I create tools for TikTok creators, edit ultra smooth 120FPS videos, and build clean, fast websites.</div>
<div style="display:flex;gap:8px;margin-top:12px;flex-wrap:wrap;justify-content:center"><span class="pill">Video Editor</span><span class="pill">Web Developer</span><span class="pill">120FPS Creator</span></div>
<div class="socialRow"><a class="socialBtn" href="https://www.tiktok.com/@just.hima" target="_blank">TikTok</a><a class="socialBtn" href="https://www.instagram.com/him4.dev" target="_blank">Instagram</a><a class="socialBtn" href="https://youtube.com/@him4dev" target="_blank">YouTube</a></div>
</div>
<div class="footer">2026 HIM4.DEV - MADE FOR CREATORS
<div class="bottomLinks">
<a href="https://www.tiktok.com/@just.hima" target="_blank">TikTok - @just.hima</a>
<a href="https://www.instagram.com/him4.dev" target="_blank">Instagram</a>
<a href="https://youtube.com/@him4dev" target="_blank">YouTube</a>
</div>
<div style="margin-top:14px;font-size:11px;color:#aaa">Follow me on TikTok: <a href="https://www.tiktok.com/@just.hima" target="_blank" style="color:#fff;font-weight:800">www.tiktok.com/@just.hima</a></div>
</div>
</div>

<div id="page2" class="page">
<div class="top"><div class="logo" onclick="secretAdminTap()">Him4<span>.dev</span></div><button onclick="showPage(1)" style="background:rgba(255,255,255,0.12);border:1px solid rgba(255,255,255,0.3);color:#fff;padding:9px 16px;border-radius:20px;font-weight:700">Back</button></div>
<div class="glass" style="padding:22px;margin-top:10px">
<h2 style="margin:0;font-size:26px">Encode Video</h2>
<p style="opacity:0.75;font-size:13px;color:#b8b8b8">60FPS is free. 120FPS is Premium - 5 free tries after login.</p>
<div id="encodeStatus" style="background:rgba(0,0,0,0.3);border:1px solid rgba(255,255,255,0.15);padding:12px;border-radius:14px;font-size:12px;line-height:1.6">Status: Guest - 60FPS Free Only</div>
<div class="uploadBox"><div style="font-size:28px;font-weight:900;letter-spacing:2px;color:#aaa">FILE</div><div style="font-weight:700;margin:8px 0">Choose Video</div><input type="file" id="fileInput" accept="video/*" style="border:none;background:transparent"></div>
<select id="fpsSelect" onchange="checkFPS()"><option value="60">60FPS - FREE - Unlimited - Safe Mode</option><option value="120">120FPS - PREMIUM - Ultra Smooth</option></select>
<div id="fpsWarning" style="display:none;background:rgba(255,215,0,0.12);border:1px solid #ffd700;padding:12px;border-radius:14px;font-size:12px;line-height:1.6;color:#fff"></div>
<button class="bigBtn" id="encodeBtn">Encode Now</button>
<div class="progress" id="progress"><div></div></div>
<div id="log">Ready... Select a video to start</div>
<video id="player" controls playsinline></video>
<a id="dlLink" style="text-decoration:none"><button class="bigBtn" id="dlBtn" style="display:none">Download Video</button></a>
<button class="ghostBtn" id="goUploadBtn" style="display:none" onclick="showPage(3)">Continue To Connect TikTok</button>
</div>
<div class="footer">HIM4.DEV<br><div class="bottomLinks"><a href="https://www.tiktok.com/@just.hima" target="_blank">TikTok - @just.hima</a></div></div>
</div>

<div id="page3" class="page">
<div class="top"><div class="logo" onclick="secretAdminTap()">Him4<span>.dev</span></div><button onclick="showPage(1)" style="background:rgba(255,255,255,0.12);border:1px solid rgba(255,255,255,0.3);color:#fff;padding:9px 16px;border-radius:20px;font-weight:700">Back</button></div>
<div class="glass" style="padding:22px;margin-top:10px">
<h2 style="margin:0;font-size:26px">Connect TikTok</h2>
<p style="opacity:0.75;font-size:13px;line-height:1.6;color:#b8b8b8">Login with TikTok to upload directly from Him4.dev.</p>
<div id="notConnected"><button class="bigBtn" onclick="connectTikTok()">Connect TikTok Account</button></div>
<div id="connected" style="display:none"><div style="background:rgba(0,0,0,0.3);padding:12px;border-radius:16px;border:1px solid rgba(255,255,255,0.15)"><b id="userName">Connected</b><br><span style="color:#8aff8a;font-weight:700;font-size:12px">Connected - Ready to Upload</span></div></div>
<div style="margin-top:16px;text-align:left"><label style="font-size:12px;letter-spacing:1px;opacity:0.7">VIDEO TITLE / CAPTION</label><textarea id="videoTitle" rows="3">Encoded in 120FPS with Him4.dev #120fps #fyp</textarea><label style="font-size:12px;letter-spacing:1px;opacity:0.7">PRIVACY</label><select id="privacySelect"><option value="SELF_ONLY">Private - Only Me</option><option value="EVERYONE" selected>Everyone - Public</option></select></div>
<div id="uploadStatus" style="font-size:12px;margin-top:10px;color:#d0d0d0;line-height:1.6">Status: Not connected yet.</div>
<button class="bigBtn" onclick="uploadToTikTok()">Upload To TikTok Now</button>
<button class="ghostBtn" onclick="disconnectTikTok()" id="disconnectBtn" style="display:none">Disconnect TikTok</button>
<button class="ghostBtn" onclick="showPage(4)">Use Web Upload Instead - Backup</button>
</div>
<div class="footer">Follow me: <a href="https://www.tiktok.com/@just.hima" target="_blank" style="color:#fff;font-weight:800">www.tiktok.com/@just.hima</a></div>
</div>

<div id="page4" class="page">
<div class="top"><div class="logo" onclick="secretAdminTap()">Him4<span>.dev</span></div><button onclick="showPage(1)" style="background:rgba(255,255,255,0.12);border:1px solid rgba(255,255,255,0.3);color:#fff;padding:9px 16px;border-radius:20px;font-weight:700">Back</button></div>
<div class="glass" style="padding:22px;margin-top:10px">
<h2 style="margin:0;font-size:26px">Web Upload - Backup</h2>
<p style="opacity:0.75;font-size:13px;line-height:1.6;color:#b8b8b8">Use this if Direct Upload is not approved yet. This keeps 120FPS because it uses Web, not App.</p>
<div style="text-align:left;font-size:13px;line-height:1.9;color:#d0d0d0;margin-top:14px"><b style="color:#fff">STEP 1 - ENCODE</b><br>Encode on Page 2 and Download.<br><br><b style="color:#fff">STEP 2 - OPEN TIKTOK WEB</b><br>Press button below.<br><br><b style="color:#fff">STEP 3 - SELECT VIDEO</b><br>Select downloaded video and Post.</div>
<a href="https://www.tiktok.com/upload" target="_blank" style="text-decoration:none"><button class="bigBtn">Open TikTok Upload</button></a>
</div>
<div class="footer">HIM4.DEV - 120FPS ENCODER PRO<br><div class="bottomLinks"><a href="https://www.tiktok.com/@just.hima" target="_blank">TikTok - @just.hima</a></div></div>
</div>

<div class="modal" id="loginModal">
<div class="glass" style="padding:24px;width:100%;max-width:380px">
<h2 style="margin:0">Login To Him4.dev</h2>
<p style="font-size:13px;color:#b8b8b8;line-height:1.6">Login to get 5 FREE 120FPS encodes.</p>
<input type="email" id="loginEmail" placeholder="Enter your email">
<input type="text" id="loginName" placeholder="Your name / TikTok username">
<button class="bigBtn" onclick="doLogin()">Login - Get 5 Free Tries</button>
<button class="goldBtn" onclick="connectTikTok()">Login With TikTok</button>
<button class="ghostBtn" onclick="closeLogin()">Cancel</button>
</div>
</div>

<div class="modal" id="premiumModal">
<div class="glass" style="padding:24px;width:100%;max-width:400px;text-align:center;max-height:90vh;overflow:auto">
<div class="premiumBadge">PREMIUM</div>
<h2 style="margin:12px 0 4px">Unlock Unlimited 120FPS</h2>
<p style="font-size:13px;color:#b8b8b8;line-height:1.7">You used all 5 free 120FPS tries.<br>Pay Rs. 1500 and unlock unlimited.</p>
<div style="text-align:left;background:rgba(0,0,0,0.3);padding:14px;border-radius:16px;font-size:13px;line-height:1.8">
<b>HOW TO PAY:</b><br>
1. Pay Rs. 1500 to below account<br>
2. Send screenshot on WhatsApp<br>
3. Get Unlock Code from Him4<br>
4. Enter code below to unlock
</div>
<div style="text-align:left;background:rgba(255,215,0,0.1);border:1px solid #ffd700;padding:14px;border-radius:16px;font-size:13px;line-height:1.8;margin-top:10px">
<b>PAYMENT DETAILS - BOC:</b><br>
<div class="copyBox"><span style="font-size:12px;opacity:0.7">Bank:</span><b>BOC</b></div>
<div class="copyBox"><span style="font-size:12px;opacity:0.7">Name:</span><b>SMCI RANJITH</b></div>
<div class="copyBox"><span style="font-size:12px;opacity:0.7">Account:</span><b>96553543</b><button class="copyBtn" onclick="copyText('96553543')">Copy</button></div>
<div class="copyBox"><span style="font-size:12px;opacity:0.7">Branch:</span><b>HATTON</b></div>
<div class="copyBox"><span style="font-size:12px;opacity:0.7">Amount:</span><b>Rs. 1500</b></div>
<div style="font-size:11px;opacity:0.7;margin-top:6px">You can also pay via Koko / eZ Cash to 0705895701</div>
</div>
<a href="https://wa.me/94705895701?text=Hi%20Him4,%20I%20paid%20Rs.%201500%20for%20Him4.dev%20Premium.%20Here%20is%20my%20screenshot." target="_blank" style="text-decoration:none"><span class="goldBtn">Send Screenshot On WhatsApp - 0705895701</span></a>
<div style="margin-top:14px;text-align:left">
<label style="font-size:12px;letter-spacing:1px;opacity:0.7">YOUR EMAIL - SAME AS LOGIN</label>
<input type="email" id="unlockEmailInput" placeholder="Enter your login email">
<label style="font-size:12px;letter-spacing:1px;opacity:0.7">ENTER UNLOCK CODE</label>
<input type="text" id="unlockCodeInput" placeholder="Example: HIM4-XXXX-XXXX">
<button class="bigBtn" onclick="unlockWithCode()">Unlock Premium</button>
<div id="codeStatus" style="font-size:12px;margin-top:8px;color:#d0d0d0"></div>
</div>
<button class="ghostBtn" onclick="closePremium()">Use 60FPS Free Instead</button>
</div>
</div>

<div class="modal" id="adminLoginModal">
<div class="glass" style="padding:24px;width:100%;max-width:380px;text-align:center">
<h2 style="margin:0">Admin Only</h2>
<p style="font-size:13px;color:#b8b8b8">Enter admin password to generate codes</p>
<input type="password" id="adminPassInput" placeholder="Admin Password">
<button class="bigBtn" onclick="checkAdminPass()">Enter Admin Panel</button>
<button class="ghostBtn" onclick="closeAdminLogin()">Cancel</button>
<div id="adminLoginStatus" style="font-size:12px;color:#ff8a8a;margin-top:8px"></div>
</div>
</div>

<div class="modal" id="adminModal">
<div class="glass" style="padding:24px;width:100%;max-width:420px;max-height:90vh;overflow:auto">
<h2 style="margin:0">Admin - Generate Code</h2>
<p style="font-size:13px;color:#b8b8b8;line-height:1.6">Type customer email / TikTok name, generate code, copy and send on WhatsApp.</p>
<label style="font-size:12px;letter-spacing:1px;opacity:0.7">CUSTOMER EMAIL OR TIKTOK NAME</label>
<input type="text" id="adminCustomerInput" placeholder="Example: user@gmail.com or @user123">
<label style="font-size:12px;letter-spacing:1px;opacity:0.7">PLAN</label>
<select id="adminPlanInput"><option value="MONTHLY">Monthly - Rs. 1500 - 30 Days</option><option value="LIFETIME">Lifetime - Unlimited</option></select>
<button class="goldBtn" onclick="generateCode()">Generate New Code</button>
<div id="generatedCodeBox" style="display:none;margin-top:14px;background:rgba(0,0,0,0.4);border:1px solid #ffd700;padding:14px;border-radius:16px;text-align:left">
<div style="font-size:11px;opacity:0.7">CODE FOR <span id="generatedFor"></span>:</div>
<div style="font-size:22px;font-weight:900;letter-spacing:1px;margin:8px 0" id="generatedCodeText"></div>
<div style="font-size:12px;color:#b8b8b8" id="generatedMsg"></div>
<button class="bigBtn" onclick="copyGeneratedCode()">Copy Code</button>
<button class="ghostBtn" onclick="copyWhatsAppMsg()">Copy WhatsApp Message</button>
</div>
<div style="margin-top:16px;text-align:left"><b>All Generated Codes:</b><div id="adminCodesList" style="margin-top:8px"></div></div>
<button class="ghostBtn" onclick="closeAdmin()">Close Admin</button>
</div>
</div>

<div class="tabBar">
<button id="tab1" class="active" onclick="showPage(1)">Home</button>
<button id="tab2" onclick="showPage(2)">Encode</button>
<button id="tab3" onclick="showPage(3)">Connect</button>
<button id="tab4" onclick="showPage(4)">Upload</button>
</div>

<script src="https://unpkg.com/@ffmpeg/ffmpeg@0.11.0/dist/ffmpeg.min.js"></script>
<script>
let adminTapCount = 0; let adminTapTimer = null;
function secretAdminTap(){
  adminTapCount++;
  clearTimeout(adminTapTimer);
  adminTapTimer = setTimeout(()=>{ adminTapCount = 0; }, 2000);
  if(adminTapCount >= 5){ adminTapCount = 0; openAdminLogin(); }
}
function showPage(n){ for(let i=1;i<=4;i++){ document.getElementById('page'+i).classList.remove('active'); document.getElementById('tab'+i).classList.remove('active'); } document.getElementById('page'+n).classList.add('active'); document.getElementById('tab'+n).classList.add('active'); window.scrollTo(0,0); }
function copyText(t){ navigator.clipboard.writeText(t); alert("Copied: " + t); }
const FREE_LIMIT = 5;
const ADMIN_PASSWORD = "Shan200720@";
function getUser(){ return JSON.parse(localStorage.getItem("him4_user") || "null"); }
function isPremium(){ return localStorage.getItem("him4_premium") === "yes"; }
function getUsed(){ return parseInt(localStorage.getItem("him4_120_used") || "0"); }
function getLeft(){ return Math.max(0, FREE_LIMIT - getUsed()); }
function updateUI(){
  const user = getUser(); const premium = isPremium(); const left = getLeft(); const used = getUsed();
  if(user){ document.getElementById("userPill").innerText = user.name || "Logged In"; document.getElementById("loginBtnTop").innerText = "Logout"; document.getElementById("loginBtnTop").onclick = logoutUser; document.getElementById("trialBox").style.display = "block"; document.getElementById("trialText").innerText = left + " / 5 Left"; document.getElementById("trialFill").style.width = (left/5*100) + "%"; document.getElementById("planPill").innerText = premium ? "PREMIUM" : "FREE TRIAL - " + left + " LEFT"; }
  else { document.getElementById("userPill").innerText = "Guest"; document.getElementById("loginBtnTop").innerText = "Login"; document.getElementById("loginBtnTop").onclick = openLogin; document.getElementById("trialBox").style.display = "none"; }
  if(premium){ document.getElementById("planPill").innerText = "PREMIUM - UNLIMITED"; document.getElementById("encodeStatus").innerHTML = "Status: Premium - Unlimited 120FPS Unlocked"; }
  else if(user){ document.getElementById("encodeStatus").innerHTML = "Status: Logged In - You have " + left + " free 120FPS tries left (" + used + " used). 60FPS is unlimited free."; }
  else { document.getElementById("encodeStatus").innerHTML = "Status: Guest - 60FPS Free Only. Login to get 5 free 120FPS tries."; }
  if(user && document.getElementById("unlockEmailInput")) document.getElementById("unlockEmailInput").value = user.email || "";
}
function openLogin(){ document.getElementById("loginModal").classList.add("show"); }
function closeLogin(){ document.getElementById("loginModal").classList.remove("show"); }
function openPremium(){ document.getElementById("premiumModal").classList.add("show"); updateUI(); }
function closePremium(){ document.getElementById("premiumModal").classList.remove("show"); document.getElementById("fpsSelect").value = "60"; checkFPS(); }
function doLogin(){ const email = document.getElementById("loginEmail").value.trim(); const name = document.getElementById("loginName").value.trim() || email.split("@")[0] || "Creator"; if(!email || !email.includes("@")){ alert("Please enter a valid email"); return; } localStorage.setItem("him4_user", JSON.stringify({email: email, name: name})); if(!localStorage.getItem("him4_120_used")) localStorage.setItem("him4_120_used", "0"); closeLogin(); updateUI(); alert("Welcome " + name + "! You got 5 free 120FPS encodes."); }
function logoutUser(){ localStorage.removeItem("him4_user"); updateUI(); }
function buyPremium(){ openPremium(); }
function getAllCodes(){ try{ return JSON.parse(localStorage.getItem("him4_all_codes") || "[]"); }catch(e){ return []; } }
function saveAllCodes(arr){ localStorage.setItem("him4_all_codes", JSON.stringify(arr)); }
function openAdminLogin(){ document.getElementById("adminLoginModal").classList.add("show"); }
function closeAdminLogin(){ document.getElementById("adminLoginModal").classList.remove("show"); }
function checkAdminPass(){
  const p = document.getElementById("adminPassInput").value;
  if(p === ADMIN_PASSWORD){ closeAdminLogin(); document.getElementById("adminModal").classList.add("show"); renderAdminCodes(); }
  else { document.getElementById("adminLoginStatus").innerText = "Wrong password"; }
}
function closeAdmin(){ document.getElementById("adminModal").classList.remove("show"); }
function generateCode(){
  const customer = document.getElementById("adminCustomerInput").value.trim();
  const plan = document.getElementById("adminPlanInput").value;
  if(!customer){ alert("Type customer email or TikTok name first"); return; }
  const chars = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
  let rand = ""; for(let i=0;i<4;i++) rand += chars[Math.floor(Math.random()*chars.length)];
  const code = "HIM4-" + rand + "-" + Math.floor(1000 + Math.random()*9000);
  const all = getAllCodes();
  all.unshift({ code: code, customer: customer, plan: plan, date: new Date().toLocaleDateString(), used: false });
  saveAllCodes(all);
  document.getElementById("generatedCodeBox").style.display = "block";
  document.getElementById("generatedFor").innerText = customer;
  document.getElementById("generatedCodeText").innerText = code;
  document.getElementById("generatedMsg").innerText = "Plan: " + plan + " | Send this code to " + customer + " on WhatsApp.";
  document.getElementById("adminCustomerInput").value = "";
  renderAdminCodes();
}
function copyGeneratedCode(){ const c = document.getElementById("generatedCodeText").innerText; navigator.clipboard.writeText(c); alert("Copied: " + c); }
function copyWhatsAppMsg(){
  const code = document.getElementById("generatedCodeText").innerText;
  const customer = document.getElementById("generatedFor").innerText;
  const msg = "Hi " + customer + "! Thanks for buying Him4.dev Premium! Your Unlock Code is: " + code + ". Go to Him4.dev > Unlock Premium > Enter your email + this code > Premium Unlocked. Enjoy unlimited 120FPS!";
  navigator.clipboard.writeText(msg); alert("WhatsApp message copied. Paste it in WhatsApp.");
}
function renderAdminCodes(){
  const all = getAllCodes();
  const el = document.getElementById("adminCodesList");
  if(all.length === 0){ el.innerHTML = "<div style='font-size:12px;opacity:0.6'>No codes yet. Generate your first code above.</div>"; return; }
  el.innerHTML = all.map((c,i) => `<div class="adminRow"><div><b>${c.code}</b><br><span style="opacity:0.7">${c.customer} - ${c.plan} - ${c.date} - ${c.used ? "USED" : "NOT USED"}</span></div><button class="copyBtn" onclick="copyAdminCode(${i})">Copy</button></div>`).join("");
}
function copyAdminCode(i){ const all = getAllCodes(); navigator.clipboard.writeText(all[i].code); alert("Copied: " + all[i].code); }
function unlockWithCode(){
  const code = document.getElementById("unlockCodeInput").value.trim().toUpperCase();
  const email = document.getElementById("unlockEmailInput").value.trim().toLowerCase();
  if(!email || !email.includes("@")){ document.getElementById("codeStatus").innerHTML = "<span style='color:#ff8a8a'>Enter your login email first.</span>"; return; }
  if(!code){ document.getElementById("codeStatus").innerHTML = "<span style='color:#ff8a8a'>Enter your code.</span>"; return; }
  const all = getAllCodes();
  const oldCodes = ["HIM4-PRO-2026","HIM4-120-1","HIM4-120-2","HIM4-120-3","HIM4-120-4","HIM4-120-5","HIM4-VIP","HIM4-1500"];
  if(oldCodes.includes(code)){
    localStorage.setItem("him4_premium", "yes"); localStorage.setItem("him4_premium_code", code); updateUI(); closePremium(); alert("Premium Unlocked! Unlimited 120FPS is now active."); return;
  }
  const found = all.find(c => c.code === code);
  if(!found){ document.getElementById("codeStatus").innerHTML = "<span style='color:#ff8a8a'>Wrong code. Check WhatsApp message from Him4.</span>"; return; }
  if(found.used){ document.getElementById("codeStatus").innerHTML = "<span style='color:#ff8a8a'>This code is already used. Contact Him4 on WhatsApp.</span>"; return; }
  found.used = true;
  saveAllCodes(all);
  localStorage.setItem("him4_premium", "yes"); localStorage.setItem("him4_premium_code", code);
  updateUI(); closePremium(); alert("Premium Unlocked! Unlimited 120FPS is now active.");
}
function checkFPS(){
  const fps = document.getElementById("fpsSelect").value; const warn = document.getElementById("fpsWarning"); const user = getUser(); const premium = isPremium(); const left = getLeft();
  if(fps === "120"){ if(premium){ warn.style.display = "block"; warn.innerHTML = "Premium Active - Unlimited 120FPS. You can encode now."; } else if(!user){ warn.style.display = "block"; warn.innerHTML = "120FPS is Premium. Please Login to get 5 FREE tries. <br><button onclick='openLogin()' style='margin-top:8px;background:#fff;color:#000;border:none;padding:8px 14px;border-radius:12px;font-weight:800'>Login Now</button>"; } else if(left <= 0){ warn.style.display = "block"; warn.innerHTML = "You used all 5 free 120FPS tries. Pay Rs. 1500 to unlock. <br><button onclick='openPremium()' style='margin-top:8px;background:#ffd700;color:#000;border:none;padding:8px 14px;border-radius:12px;font-weight:800'>Unlock Premium Rs. 1500</button>"; } else { warn.style.display = "block"; warn.innerHTML = "You have " + left + " free 120FPS tries left. After this encode, you will have " + (left-1) + " left."; } } else { warn.style.display = "none"; }
}
if(window.location.hash === "#admin"){ setTimeout(()=> openAdminLogin(), 500); }
const TIKTOK_CLIENT_KEY = "YOUR_CLIENT_KEY_HERE";
const REDIRECT_URI = "https://him4.dev/callback";
const SCOPES = "user.info.basic,video.publish,video.upload";
function connectTikTok(){
  const state = Math.random().toString(36).substring(2); localStorage.setItem("tiktok_state", state);
  if(TIKTOK_CLIENT_KEY === "YOUR_CLIENT_KEY_HERE"){
    const name = prompt("Demo Mode - Enter your TikTok username to simulate TikTok Login:");
    if(name){ localStorage.setItem("him4_user", JSON.stringify({email: name+"@tiktok", name: name})); if(!localStorage.getItem("him4_120_used")) localStorage.setItem("him4_120_used", "0"); localStorage.setItem("tiktok_access_token", "demo_token"); localStorage.setItem("tiktok_open_id", name); updateUI(); showConnected(); alert("Connected as @" + name + ". You got 5 free 120FPS tries."); }
    return;
  }
  const authUrl = "https://www.tiktok.com/v2/auth/authorize/?" + "client_key=" + TIKTOK_CLIENT_KEY + "&scope=" + encodeURIComponent(SCOPES) + "&response_type=code" + "&redirect_uri=" + encodeURIComponent(REDIRECT_URI) + "&state=" + state; window.location.href = authUrl;
}
function showConnected(){ document.getElementById("notConnected").style.display = "none"; document.getElementById("connected").style.display = "block"; document.getElementById("disconnectBtn").style.display = "block"; document.getElementById("userName").innerText = "TikTok User - " + (localStorage.getItem("tiktok_open_id") || "Connected"); document.getElementById("uploadStatus").innerText = "Status: Connected. Ready to upload."; }
function disconnectTikTok(){ localStorage.removeItem("tiktok_access_token"); localStorage.removeItem("tiktok_open_id"); location.reload(); }
async function uploadToTikTok(){
  const token = localStorage.getItem("tiktok_access_token"); if(!token){ document.getElementById("uploadStatus").innerText = "Please connect TikTok first."; return; }
  const videoUrl = document.getElementById("player").src; if(!videoUrl || videoUrl === window.location.href){ alert("Please encode a video first"); showPage(2); return; }
  document.getElementById("uploadStatus").innerText = "Uploading to TikTok... Please wait";
  try{ const blob = await fetch(videoUrl).then(r => r.blob()); const form = new FormData(); form.append("video", blob, "him4_video.mp4"); form.append("access_token", token); form.append("title", document.getElementById("videoTitle").value); const res = await fetch("/api/tiktok/upload", {method:"POST", body: form}); const data = await res.json(); document.getElementById("uploadStatus").innerText = "Result: " + JSON.stringify(data); } catch(e){ document.getElementById("uploadStatus").innerText = "Backend needed for real direct upload. Use Web Upload on Page 4 for now."; }
}
const { createFFmpeg, fetchFile } = FFmpeg;
let ffmpeg = createFFmpeg({ log: false });
let logEl = document.getElementById('log'); let player = document.getElementById('player'); let progress = document.getElementById('progress');
document.getElementById('encodeBtn').onclick = async () => {
  let fileInput = document.getElementById('fileInput'); if(!fileInput.files[0]){ alert("Please select a video first!"); return; }
  let fps = document.getElementById('fpsSelect').value;
  if(fps === "120"){ const user = getUser(); const premium = isPremium(); const left = getLeft(); if(!user){ openLogin(); alert("120FPS is Premium. Login to get 5 FREE tries."); return; } if(!premium && left <= 0){ openPremium(); return; } }
  logEl.innerHTML = "Loading Encoder... Please stay on WiFi"; progress.style.display = 'block';
  try{
    if(!ffmpeg.isLoaded()) await ffmpeg.load();
    let file = fileInput.files[0]; ffmpeg.FS('writeFile', 'input.mp4', await fetchFile(file));
    logEl.innerHTML += "<br>Encoding to "+fps+"FPS... Please wait";
    await ffmpeg.run('-i','input.mp4','-vf','fps='+fps+',scale=1080:1920:force_original_aspect_ratio=decrease,pad=1080:1920:(ow-iw)/2:(oh-ih)/2','-r',fps,'-c:v','libx264','-preset','veryfast','-crf','18','-pix_fmt','yuv420p','-c:a','aac','-b:a','128k','-movflags','+faststart','output.mp4');
    let data = ffmpeg.FS('readFile','output.mp4'); let url = URL.createObjectURL(new Blob([data.buffer], {type:'video/mp4'})); player.src = url; player.style.display = 'block';
    let dl = document.getElementById('dlLink'); dl.href = url; dl.download = 'him4dev_'+fps+'fps.mp4'; document.getElementById('dlBtn').style.display = 'block'; document.getElementById('goUploadBtn').style.display = 'block'; progress.style.display = 'none';
    if(fps === "120" && !isPremium()){ let used = getUsed() + 1; localStorage.setItem("him4_120_used", used.toString()); updateUI(); logEl.innerHTML += "<br>DONE. You used " + used + " / 5 free 120FPS tries. " + getLeft() + " left."; if(getLeft() === 0){ setTimeout(()=> openPremium(), 800); } } else { logEl.innerHTML += "<br>DONE. Now go to Connect page."; }
  } catch(e){ progress.style.display = 'none'; logEl.innerHTML += "<br>Error: "+e.message; }
};
updateUI(); checkFPS();
</script>
</body>
</html> 