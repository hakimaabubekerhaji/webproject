import { createTheme } from "@mui/material/styles";

const theme = createTheme({
  palette: {
    primary: {
      main: "#4B2E2B", // dark espresso brown
      contrastText: "#FAF6F1",
    },
    secondary: {
      main: "#C08552", // warm caramel accent
    },

    background: {
      default: "#F5EFE6", // latte beige
      paper: "#FFF9F3",   // soft cream
    },

    text: {
      primary: "#2B1B17", // deep coffee black
      secondary: "#6F4E37", // cocoa brown
    },

    error: {
      main: "#B23A3A",
    },

    success: {
      main: "#7A9B76", // muted sage (natural café touch)
    },
  },

  typography: {
    fontFamily: "'Poppins', 'Roboto', 'Helvetica', 'Arial', sans-serif",

    h1: { fontWeight: 700, color: "#2B1B17" },
    h2: { fontWeight: 700, color: "#2B1B17" },
    h3: { fontWeight: 600 },
    h4: { fontWeight: 600 },

    body1: {
      lineHeight: 1.7,
      color: "#3E2723",
    },

    button: {
      textTransform: "none",
      fontWeight: 600,
      letterSpacing: 0.4,
    },
  },

  shape: {
    borderRadius: 16,
  },

  components: {
    MuiAppBar: {
      defaultProps: {
        elevation: 2,
      },
      styleOverrides: {
        root: {
          backgroundColor: "#4B2E2B",
        },
      },
    },

    MuiButton: {
      styleOverrides: {
        root: {
          borderRadius: 26,
          paddingLeft: 24,
          paddingRight: 24,
        },

        containedPrimary: {
          backgroundColor: "#4B2E2B",
          color: "#FAF6F1",
          "&:hover": {
            backgroundColor: "#3A1F1B",
          },
        },

        outlinedPrimary: {
          borderColor: "#4B2E2B",
          color: "#4B2E2B",
          "&:hover": {
            backgroundColor: "rgba(75, 46, 43, 0.08)",
          },
        },
      },
    },

    MuiCard: {
      styleOverrides: {
        root: {
          backgroundColor: "#FFF9F3",
          borderRadius: 20,
          boxShadow: "0 8px 22px rgba(0,0,0,0.10)",
        },
      },
    },

    MuiChip: {
      styleOverrides: {
        root: {
          fontWeight: 600,
          backgroundColor: "#EADBC8",
          color: "#4B2E2B",
        },
      },
    },
  },
});

export default theme;
