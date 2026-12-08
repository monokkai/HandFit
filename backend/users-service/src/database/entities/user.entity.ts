import {
  Entity,
  Column,
  PrimaryGeneratedColumn,
  CreateDateColumn,
  UpdateDateColumn,
} from "typeorm";

@Entity("Users")
export class User {
  @PrimaryGeneratedColumn({ name: "Id", type: "bigint" })
  id!: number;

  @Column({ name: "Username", type: "varchar", length: 255, unique: true })
  username!: string;

  @Column({ name: "Email", type: "varchar", length: 255, unique: true })
  email!: string;

  @Column({ name: "PasswordHash", type: "varchar", length: 255 })
  passwordHash!: string;

  @CreateDateColumn({ name: "CreatedAt", type: "timestamp", nullable: true })
  createdAt!: Date;

  @UpdateDateColumn({ name: "UpdatedAt", type: "timestamp", nullable: true })
  updatedAt!: Date;

  @Column({ name: "LastLoginAt", type: "timestamp", nullable: true })
  lastLoginAt!: Date | null;

  @Column({ name: "IsActive", type: "tinyint", width: 1, default: 1 })
  isActive!: boolean;

  @Column({
    name: "RefreshToken",
    type: "varchar",
    length: 255,
    nullable: true,
  })
  refreshToken!: string | null;

  @Column({ name: "RefreshTokenExpiryTime", type: "datetime", nullable: true })
  refreshTokenExpiryTime!: Date | null;

  @Column({ name: "AvatarUrl", type: "varchar", length: 500, nullable: true })
  avatarUrl!: string | null;
}
