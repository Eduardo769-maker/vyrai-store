import type { Metadata } from "next";
import "./globals.css";
export const metadata: Metadata = {
  title: "VYRAI — Compre com inteligência",
  description: "Descubra tecnologia, compare opções e escolha com inteligência."
};
export default function RootLayout({children}:{children:React.ReactNode}) {
  return <html lang="pt-BR"><body>{children}</body></html>;
}