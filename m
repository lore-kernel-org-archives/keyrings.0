Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609154;
	b=BZw+FHpJoO11hAg4kLM9foscmmvlHYD8bCKiq7IX69LhKhwQmtlSddJYeFOo5JhypFZ/
	 HwhiNPgOd43E/dhMzR2bjjTBM7AcrVMwaxfYNYlBctSEz27wNrBEz8FujrRRLenmgblmA
	 ddtfXTquY8SENZiGffHnJe+vTpQaZQwsBcw63ZPsrgOer9W8Yneu95hzr5VjzWbZhxfLu
	 FLnn9tqRy1gI90odGzGYnAMnj6pu8KHiArXbDYNJfav7e5yXZrCAqNfOWQiOLrB4M5dcH
	 osipIdQFTqFBvGjMVSLjlZeiXX6RC0d2GR04A87TrrzrTeurwAit4qY5LnOIQjhrkZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609154;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZdQXtMLRLqdyMByfHoUY6E6F/X2yrMC/eR8S+GBwj2Q=;
	b=Wt+Vqb5oEpACqLtL5MkZzQoLSmTIa8Ng+gxvGkJKnF7pLneWH9d3Td9U0RPc2laxZCrx
	 bHXQHmnx9EFJqv2M+3Xl810GHnzRoCw+iKnI/OWJqVOqzltlch+Rk41e3gblxFjR/J3Ph
	 64Zp9PoYa7GeqdCHERwJ9q6qItJjKlrifYwcNGhDAJl1gbu5oodfkQMimIZv2o3UuMPFM
	 6XZkIS9GVN0Qg61SA8qTgN3N3TygSOYPcij/ZbZEF3xfAqGYGQoG2p3jZ/gQFu9v8lLVP
	 Dy/C4IpsfSJoDSRLTseN2evdC9uZhr3YXlCJucZM9DoHRqp3BxQo5JzPIQTXj/fmo1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAsR8seT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71F5606A331;
	Fri, 18 Dec 2026 15:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAsR8seT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A21A21F000DB;
	Fri, 18 Dec 2026 15:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609154;
	bh=ZdQXtMLRLqdyMByfHoUY6E6F/X2yrMC/eR8S+GBwj2Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oAsR8seTR5zPyn1da+8reOX/LJeMfHvRLUW4qtstK4GxTYhQaujhdU111ryhu3QOl
	 2RynUbmDEra0xMLT4mRnQO3WI6AEQ7aZxPU2kqS2G+y7BIxUDZ+1KaI4jjtPcmPsgj
	 gzSZjGXenok6XEMrLiB6WOVqA/46PRRWs8aFx+qUMGMSc8qeERqL+cOqbGj0xfS7jB
	 GKlYwGeIURqklamI0RDziA6f5WyQubEGy1XOT/xcOHr/Vdyj348zq2rUvIlThng+b1
	 KZeBrdxYBw2PHv0BzUfx8hmRuRvzFe92s2g4iPtjH6VPYRPKkwBD71Rt7KBA5SbzPs
	 H2Kjmct1HQhCg==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 16:51:59 +0100
Subject: [PATCH v12 07/11] nvme-keyring: add 'dhchap' key type
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-dhchap-keyring-v4-v12-7-e6c531595986@kernel.org>
References: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
In-Reply-To: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
 Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>, 
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>, 
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org, 
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-hardening@vger.kernel.org, Hannes Reinecke <hare@kernel.org>, 
 Martin Belanger <martin.belanger@dell.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797609118; l=9633;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=JJrpRmKrw/3z1ee7Rzx3njh9C8spVLHN+cnsOxmRcUk=;
 b=OSjBIlGt7AYrDT4wWDumS1A47glz6KKsqAFVBT0QnxEKjNyumVdBGdWlsDjAUGYEdftdf/qRF
 +da0q4U4pQjCZyo7Q/ut3OK2TLihFZ4aRnQQjZwKB7vKcVDflpjPkRY
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

Add a 'dhchap' keytype to store DH-HMAC-CHAP secret keys.
Keys are stored with a 'user-type' compatible payload, such
that one can use 'user_read()' to access the raw contents
and the 'read()' callback to get the base64-encoded key
data in the DH-HMAC-CHAP secret representation.

With the upcoming keystore rework each key will hold a
reference on the associated keytype, so we cannot have the
keyring and the keytype definitions in the same file.
So implement keytype 'dhchap' in a separate module to avoid
circular dependencies.

Reviewed-by: Martin Belanger <martin.belanger@dell.com>
Tested-by: Martin Belanger <martin.belanger@dell.com>
Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 MAINTAINERS                          |   1 +
 drivers/nvme/common/Kconfig          |   6 +
 drivers/nvme/common/Makefile         |   2 +
 drivers/nvme/common/keytype-dhchap.c | 236 +++++++++++++++++++++++++++++++++++
 4 files changed, 245 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 5a329c4d10c4247f24542b468d6411d976486515..987250c5f07cbe8b52f115a3ef5f7d500690a0e1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20051,6 +20051,7 @@ NVM EXPRESS FABRICS AUTHENTICATION
 M:	Hannes Reinecke <hare@suse.de>
 L:	linux-nvme@lists.infradead.org
 S:	Supported
+F:	drivers/nvme/common/keytype-dhchap.c
 F:	drivers/nvme/common/keytype-psk.c
 F:	drivers/nvme/host/auth.c
 F:	drivers/nvme/target/auth.c
diff --git a/drivers/nvme/common/Kconfig b/drivers/nvme/common/Kconfig
index 069d996ff7491a11a8763842610d4c968eb6d1a6..8317e7185b9ee4305c984acfe9c9bac13b192191 100644
--- a/drivers/nvme/common/Kconfig
+++ b/drivers/nvme/common/Kconfig
@@ -9,6 +9,12 @@ config NVME_KEYTYPE_PSK
        tristate
        select KEYS
 
+config NVME_KEYTYPE_DHCHAP
+       tristate
+       select KEYS
+       select CRC32
+       select NVME_KEYRING
+
 config NVME_AUTH
 	tristate
 	select CRYPTO
diff --git a/drivers/nvme/common/Makefile b/drivers/nvme/common/Makefile
index 60369d25a217032492169f5a1eff0be45baca7a3..2b8e94fb5bc23484ea9f14573a8371b10e9d0f88 100644
--- a/drivers/nvme/common/Makefile
+++ b/drivers/nvme/common/Makefile
@@ -4,10 +4,12 @@ ccflags-y			+= -I$(src)
 
 obj-$(CONFIG_NVME_AUTH)		+= nvme-auth.o
 obj-$(CONFIG_NVME_KEYTYPE_PSK)	+= nvme-keytype-psk.o
+obj-$(CONFIG_NVME_KEYTYPE_DHCHAP) += nvme-keytype-dhchap.o
 obj-$(CONFIG_NVME_KEYRING)	+= nvme-keyring.o
 
 nvme-auth-y			+= auth.o
 nvme-keytype-psk-y		+= keytype-psk.o
+nvme-keytype-dhchap-y		+= keytype-dhchap.o
 nvme-keyring-y			+= keyring.o
 
 obj-$(CONFIG_NVME_AUTH_KUNIT_TEST) += tests/auth_kunit.o
diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/keytype-dhchap.c
new file mode 100644
index 0000000000000000000000000000000000000000..92a988e483c390927c0d43cbe04d3dd74f6382be
--- /dev/null
+++ b/drivers/nvme/common/keytype-dhchap.c
@@ -0,0 +1,236 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2023 Hannes Reinecke, SUSE Labs
+ */
+
+#include <linux/module.h>
+#include <linux/crc32.h>
+#include <linux/base64.h>
+#include <linux/unaligned.h>
+#include <linux/seq_file.h>
+#include <linux/key-type.h>
+#include <keys/user-type.h>
+#include <linux/nvme.h>
+#include <linux/nvme-tcp.h>
+#include <linux/nvme-keyring.h>
+
+/**
+ * nvme_dhchap_psk_preparse - prepare DH-HMAC-CHAP key data
+ * @prep: preparsed payload of the key data
+ *
+ * Decode the DH-HMAC-CHAP key data passed in @prep and
+ * store the resulting binary data. The binary data includes
+ * space for the CRC, the version, and the hmac identifier,
+ * but the data length is just the key data without the CRC.
+ * This allows the user to read the key data via the
+ * 'user_read()' function. The additional 'version' ahd 'hmac'
+ * data is used in the ->read() callback to generate the
+ * base64 encoded key.
+ */
+static int nvme_dhchap_psk_preparse(struct key_preparsed_payload *prep)
+{
+	struct user_key_payload *upayload;
+	size_t datalen = prep->datalen;
+	int ret = -EINVAL, offset = 0;
+	char *data, *p;
+	u32 crc;
+	u8 version = 1, hmac;
+
+	/* Limit the maximum size of a key to 1k to avoid overflow */
+	if (!prep->data || prep->datalen < 10 || prep->datalen > 1024) {
+		pr_debug("%s: Invalid key data length %zu\n",
+			 __func__, prep->datalen);
+		goto out_err;
+	}
+	data = kzalloc(prep->datalen + 1, GFP_KERNEL);
+	if (!data) {
+		ret = -ENOMEM;
+		goto out_err;
+	}
+	memcpy(data, prep->data, prep->datalen);
+	if (sscanf(data, "DHHC-1:%02hhu:%n", &hmac, &offset) != 1) {
+		pr_debug("%s: invalid key header\n", __func__);
+		goto out_free_data;
+	}
+
+	if (hmac > 3) {
+		pr_debug("%s: invalid hash id %d\n", __func__, hmac);
+		goto out_free_data;
+	}
+
+	/* skip header and final ':' character */
+	if (offset > prep->datalen) {
+		pr_debug("%s: invalid key data\n", __func__);
+		goto out_free_data;
+	}
+	datalen = prep->datalen - offset;
+	p = memchr(data + offset, ':', datalen);
+	if (p) {
+		*p = '\0';
+		datalen = strlen(data);
+		datalen -= offset;
+	}
+
+	/*
+	 * payload is < key | version | hmac >
+	 * base64 decode will always return less data
+	 * than the encoded data, so allocating the size
+	 * of the encoded data will be large enough.
+	 */
+	upayload = kzalloc(sizeof(*upayload) + datalen, GFP_KERNEL);
+	if (!upayload) {
+		ret = -ENOMEM;
+		goto out_free_data;
+	}
+
+	/* decode the data */
+	prep->payload.data[0] = upayload;
+	ret = base64_decode(data + offset, datalen, upayload->data,
+			    true, BASE64_STD);
+	if (ret < 0) {
+		pr_debug("%s: Failed to decode key\n", __func__);
+		ret = -EINVAL;
+		goto out_free_payload;
+	}
+	if (ret != 36 && ret != 52 && ret != 68) {
+		pr_debug("%s: invalid decoded key size '%d'\n",
+			 __func__, ret);
+		ret = -EINVAL;
+		goto out_free_payload;
+	}
+	ret -= 4;
+	crc = ~crc32(~0, upayload->data, ret);
+	if (get_unaligned_le32(upayload->data + ret) != crc) {
+		/* CRC mismatch */
+		pr_debug("%s: CRC mismatch for key\n", __func__);
+		ret = -EKEYREJECTED;
+		goto out_free_payload;
+	}
+	/* append version and hmac to the payload */
+	upayload->data[ret + 4] = version;
+	upayload->data[ret + 5] = hmac;
+	upayload->datalen = ret;
+	prep->quotalen = ret + 6;
+	prep->datalen = ret + 6;
+	kfree_sensitive(data);
+	return 0;
+out_free_payload:
+	kfree_sensitive(upayload);
+out_free_data:
+	kfree_sensitive(data);
+out_err:
+	prep->payload.data[0] = NULL;
+	prep->quotalen = 0;
+	return ret;
+}
+
+/**
+ * nvme_dhchap_encoded_key_size - Size of the base64-encoded key
+ * @size: size of the decoded key
+ *
+ * Returns the expected size of the key after base64 encoding
+ * including 4 bytes of CRC.
+ */
+static inline int nvme_dhchap_encoded_key_size(int size)
+{
+	int keylen = -EINVAL;
+
+	switch (size) {
+	case 32:
+		keylen = 48;
+		break;
+	case 48:
+		keylen = 72;
+		break;
+	case 64:
+		keylen = 92;
+		break;
+	default:
+		break;
+	}
+	return keylen;
+}
+
+/**
+ * nvme_dhchap_psk_read - read callback for dhchap key types
+ * @key: key to read from
+ * @buffer: buffer for the key contents
+ * @buflen: length of @buffer
+ *
+ * Formats the DH-HMAC-CHAP key in base64-encoded form as
+ * defined in the NVM Express TCP Transport Specification Rev 1.1,
+ * Section 3.6.1.5 'PSK Interchange Format'. The payload of @key
+ * is assumed to be of 'struct user_key_payload', with the data
+ * consisting of the key data of length 'upayload->datalen', followed
+ * by four bytes of CRC, one byte version, and one byte hmac fields.
+ */
+static long nvme_dhchap_psk_read(const struct key *key,
+				 char *buffer, size_t buflen)
+{
+	const struct user_key_payload *upayload;
+	size_t datalen, keylen;
+	u8 version, hmac;
+	long ret;
+
+	upayload = user_key_payload_locked(key);
+	/*
+	 * Expected output string length:
+	 * strlen("DHHC-") +
+	 * version (= 1) +
+	 * ':' (= 1) +
+	 * hmac (= 2) +
+	 * ':' (= 1) +
+	 * encoded base64 key length +
+	 * ':' (= 1)
+	 */
+	ret = nvme_dhchap_encoded_key_size(upayload->datalen);
+	if (ret < 0)
+		return ret;
+	keylen = ret + 11;
+	if (!buffer || !buflen)
+		return keylen;
+	else if (buflen < keylen)
+		return keylen;
+
+	memset(buffer, 0, buflen);
+	version = upayload->data[upayload->datalen + 4];
+	hmac = upayload->data[upayload->datalen + 5];
+	ret = sprintf(buffer, "DHHC-%01hhu:%02hhu:", version, hmac);
+	if (ret < 0)
+		return -ENOKEY;
+	/* Include the trailing CRC */
+	datalen = upayload->datalen + 4;
+	ret += base64_encode(upayload->data, datalen, buffer + ret,
+			     true, BASE64_STD);
+	buffer[ret] = ':';
+	ret++;
+	return ret;
+}
+
+static struct key_type nvme_dhchap_psk_key_type = {
+	.name           = "dhchap",
+	.preparse       = nvme_dhchap_psk_preparse,
+	.free_preparse  = user_free_preparse,
+	.instantiate    = generic_key_instantiate,
+	.update         = user_update,
+	.revoke         = user_revoke,
+	.destroy        = user_destroy,
+	.describe       = user_describe,
+	.read           = nvme_dhchap_psk_read,
+};
+
+static int __init nvme_keytype_dhchap_init(void)
+{
+	return register_key_type(&nvme_dhchap_psk_key_type);
+}
+
+static void __exit nvme_keytype_dhchap_exit(void)
+{
+	unregister_key_type(&nvme_dhchap_psk_key_type);
+}
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Hannes Reinecke <hare@suse.de>");
+MODULE_DESCRIPTION("NVMe DH-HMAC-CAP keytype implementation");
+module_init(nvme_keytype_dhchap_init);
+module_exit(nvme_keytype_dhchap_exit);

-- 
2.51.0

