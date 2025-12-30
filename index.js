// ================== COZY CAFE FONT ==================
import "@fontsource/playfair-display/400.css";
import "@fontsource/playfair-display/500.css";
import "@fontsource/playfair-display/600.css";
import "@fontsource/playfair-display/700.css";

// ================== REACT ==================
import React from "react";
import { createRoot } from "react-dom/client";
import { BrowserRouter } from "react-router-dom";

// ================== APP ==================
import App from "./App";
import theme from "./theme";

// ================== MUI ==================
import { ThemeProvider } from "@mui/material/styles";
import CssBaseline from "@mui/material/CssBaseline";

// ================== CONTEXT ==================
import { CartProvider } from "./context/CartContext";

// ================== ROOT ==================
const container = document.getElementById("root");

if (!container) {
  throw new Error("Root container missing");
}

const root = createRoot(container);

// ================== RENDER ==================
root.render(
  <React.StrictMode>
    <BrowserRouter>
      <CartProvider>
        <ThemeProvider theme={theme}>
          <CssBaseline />
          <App />
        </ThemeProvider>
      </CartProvider>
    </BrowserRouter>
  </React.StrictMode>
);
