# Wedding Mock API

    npm install
    npm start

Endpoints
- GET    /home-items            list (add ?fail=1 for error, ?empty=1 for empty)
- GET    /home-items/:id        detail
- POST   /home-items            create  { title, description, image_url }
- PUT    /home-items/:id        update
- DELETE /home-items/:id        delete

Options: PORT=3000  DELAY=800 (ms, set 0 to disable)
