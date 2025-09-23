import styles from './Input.module.css'
export function Input ({text, placeholder, value, onChange}) {
    return (
        <div className={styles.container}>
            <span className={styles.span}>{text}</span>
            <input 
                className={styles.input}
                type="text"
                placeholder={placeholder}
                value={value}
                onChange={onChange}/>
        </div>
    )
}