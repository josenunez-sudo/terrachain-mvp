export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body style={{fontFamily:"Inter, system-ui, Arial", margin:0, padding:0}}>
        <div style={{maxWidth:980, margin:"0 auto", padding:24}}>
          <h1>TerraChain MVP</h1>
          <p style={{color:"#666"}}>International crypto property management</p>
          {children}
        </div>
      </body>
    </html>
  );
}
