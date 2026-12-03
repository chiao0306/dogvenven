# 高雄流行音樂中心 3D 狗狗漫遊 (KMC 3D Dog Game)

單頁式 3D 網頁遊戲（約 403 KB），可直接部署到 **Firebase Hosting** 或 **Google Cloud Run** 分享給朋友遊玩。

## 專案結構

- `public/index.html`：完整 3D 網頁遊戲（已內嵌輕量化 8 骨骼狗狗模型與高流場景）
- `Dockerfile`、`nginx.conf.template`：Cloud Run 專用 Nginx 容器設定（支援動態 `PORT` 與 gzip 壓縮）
- `firebase.json`、`.firebaserc`：Firebase Hosting 靜態託管設定

---

## 方式一：部署到 Firebase Hosting（最快、免費額度高）

1. 安裝 Firebase CLI（若尚未安裝）：
   ```bash
   npm install -g firebase-tools
   ```
2. 登入並指定你的 Firebase 專案 ID（或直接修改 `.firebaserc` 內的 `YOUR_FIREBASE_PROJECT_ID`）：
   ```bash
   firebase login
   firebase use --add
   ```
3. 一鍵部署：
   ```bash
   firebase deploy --only hosting
   ```
部署完成後終端機會顯示 `https://<你的專案>.web.app` 網址，直接傳給朋友即可在手機或電腦瀏覽器遊玩。

---

## 方式二：推上 GitHub 並部署到 Google Cloud Run

### 1. 推送到 GitHub
```bash
git init
git add .
git commit -m "feat: Kaohsiung Music Center 3D dog web game"
git branch -M main
git remote add origin https://github.com/<你的帳號>/<你的Repo>.git
git push -u origin main
```

### 2. 直接從本機一鍵部署到 Cloud Run（台灣機房 `asia-east1`）
```bash
gcloud run deploy kmc-dog-game \
  --source . \
  --region asia-east1 \
  --allow-unauthenticated
```

或是在 Google Cloud Console → Cloud Run →「從存放區持續部署」連結剛才的 GitHub Repo，選擇偵測 `Dockerfile` 即可自動建置上線。
