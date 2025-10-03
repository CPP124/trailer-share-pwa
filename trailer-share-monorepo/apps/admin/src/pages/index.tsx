import Link from 'next/link';

export default function Home() {
  return (
    <main style={{padding: 24}}>
      <h1>Trailer Admin</h1>
      <ul>
        <li><Link href="/trailers">Trailers</Link></li>
        <li><Link href="/bookings">Bookings</Link></li>
        <li><Link href="/users">Users</Link></li>
      </ul>
    </main>
  )
}
