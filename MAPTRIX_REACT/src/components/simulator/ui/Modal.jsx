export function Modal({ children, onClose }) {
    return (
        <div style={{
            position: 'fixed', top: 0, left: 0, width: '100%', height: '100%',
            backgroundColor: 'rgba(0,0,0,0.5)', display: 'flex', justifyContent: 'center', alignItems: 'center',
            zIndex: 9999
        }}>
            <div style={{
                backgroundColor: 'white', padding: '20px', borderRadius: '8px',
                boxShadow: '0 4px 6px rgba(0,0,0,0.1)', minWidth: '300px'
            }}>
                {children}
            </div>
        </div>
    );
}