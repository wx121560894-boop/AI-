import React from 'react';
import styles from './ComponentName.module.css';

interface ComponentNameProps {
  /** 标题文本 */
  title: string;
  /** 是否加载中 */
  loading?: boolean;
  /** 自定义类名 */
  className?: string;
  /** 点击回调 */
  onClick?: () => void;
}

const ComponentName: React.FC<ComponentNameProps> = ({
  title,
  loading = false,
  className,
  onClick,
}) => {
  // ---- 加载态 ----
  if (loading) {
    return <div className={styles.skeleton}>加载中...</div>;
  }

  // ---- 空态 ----
  if (!title) {
    return <div className={styles.empty}>暂无内容</div>;
  }

  // ---- 正常态 ----
  return (
    <div
      className={`${styles.container} ${className || ''}`}
      onClick={onClick}
    >
      <h3 className={styles.title}>{title}</h3>
    </div>
  );
};

export default ComponentName;
