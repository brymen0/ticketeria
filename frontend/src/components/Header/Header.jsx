import styles from './Header.module.css'
import logo from '../../assets/react.svg'
export function Header () {
    return (
        <header className={styles.header}>
            <div className={styles.logoContainer}>
                <strong>Ticket TRIM</strong>
                <img src={logo} alt="Logo Ticket TRIM" />
            </div>
            <div className={styles.navContainer}>
                <nav className={styles.nav}>
                    <a href="/">Inicio</a>
                    <a href="/">Eventos</a>
                    <a href="/">Sobre Nosotros</a>
                    <a href="/">Registrate</a>
                    <a href="/iniciar-sesion">Iniciar Sesión</a>
                </nav>
            </div>
        </header>
    )
}