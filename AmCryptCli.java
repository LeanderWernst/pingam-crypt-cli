import com.iplanet.am.util.AMPasswordUtil;

public class AmCryptCli {
    public static void main(String[] args) {
        if (args.length != 3 || !(args[0].equals("encrypt") || args[0].equals("decrypt"))) {
            System.err.println("Usage: java AmCryptCli <encrypt|decrypt> <pwdEncKey> <value>");
            System.exit(1);
        }

        System.setProperty("am.encryption.pwd", args[1]);
        System.setProperty("com.iplanet.security.encryptor", "com.iplanet.services.util.JCEEncryption");

        String mode = args[0];
        String value = args[2];

        if (mode.equals("encrypt")) {
            System.out.println(AMPasswordUtil.encrypt(value));
        } else {
            System.out.println(AMPasswordUtil.decrypt(value));
        }
    }
}