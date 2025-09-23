import { Input } from "../../components/Input/Input"
import styles from './LoginPage.module.css'

export function LoginPage () {
    return (
        <div className={styles.container}>
            <Input text={'Correo Electronico'} placeholder={'example@hotmail.com'}></Input>
            <Input text={'Contraseña'} placeholder={'Contraseña'}></Input>
        </div>
    )
}