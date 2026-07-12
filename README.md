# mind_signal
MindSignal – An AI-powered Mental Health Detection and Wellness Platform that analyzes facial expressions, voice, and text sentiment to provide emotion detection, mental wellness insights, and personalized recommendations using React, FastAPI, TensorFlow, and MongoDB.
# MindSignal – AI Mental Health Detection & Wellness Platform

MindSignal is a full-stack AI-powered mental health detection and wellness platform designed to analyze a user's emotional state using facial expressions, voice, and text sentiment. The system combines multiple AI models to provide accurate emotion recognition, mental wellness insights, and personalized recommendations.

## Features
- User Authentication (JWT)
- Facial Emotion Detection
- Voice Emotion Analysis
- Text Sentiment Analysis
- AI Chatbot Support
- Mental Wellness Dashboard
- Real-time Analytics
- Personalized Recommendations
- Admin Dashboard
- Secure MongoDB Database

## Tech Stack
- Frontend: React.js, Tailwind CSS, Framer Motion
- Backend: FastAPI (Python)
- Database: MongoDB
- AI/ML: TensorFlow, OpenCV, DeepFace, Librosa, Hugging Face Transformers
- Authentication: JWT

## Purpose
MindSignal aims to promote mental well-being by providing AI-assisted emotional analysis and wellness support through an intuitive, secure, and user-friendly platform.
# How to Run MindSignal

## Prerequisites

* Python 3.10 or later
* Node.js (v18 or later)
* npm
* MongoDB
* Git

## Installation

### 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/MindSignal.git
cd MindSignal
```

### 2. Install Frontend Dependencies

```bash
cd frontend
npm install
npm run dev
```

### 3. Install Backend Dependencies

Open a new terminal:

```bash
cd backend
pip install -r requirements.txt
```

### 4. Add the Dataset

Download the required datasets for facial emotion, voice emotion, and text sentiment analysis. Since GitHub has file size limitations, the datasets are **not included** in this repository.

Place the datasets in the appropriate folders:

```
backend/
├── dataset/
│   ├── face/
│   ├── voice/
│   └── text/
```

### 5. Configure MongoDB

Start the MongoDB server and update the MongoDB connection string in the backend configuration if required.

### 6. Run the Backend

```bash
uvicorn app:app --reload
```

### 7. Open the Application

Frontend:

```
http://localhost:5173
```

Backend API:

```
http://127.0.0.1:8000
```

## Features

* User Authentication
* Face Emotion Detection
* Voice Emotion Analysis
* Text Sentiment Analysis
* AI Chatbot
* Mental Wellness Dashboard
* Personalized Recommendations
* Secure MongoDB Database
* Real-time Analytics
