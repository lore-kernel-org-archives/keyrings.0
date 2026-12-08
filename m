Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732509;
	b=v0GsjCb9sn6YzNY1iPUvfrEn8kC/qrZBJMAO0FlaEur6BEB0qDIMTOjVihUdUQikazz3
	 aA5n+coQ4MTbz5bMXyA3p0Y52eDv80isKwUqR/luqpcp+dSkwzIT5ejHth8+XDwpzBcBh
	 IhVA4Cl66PLl4yM6eF/xRxBlvSK3HrclXjRBpFgqhNF4H/Hvft4ZJAgKhYJKLRVaLIJAj
	 BGfiXuAa1J5Zvfl8BXBiaqe9p0R68stryq1u+Wp2w3lSYE7lDdpn/lzIaibm8t5aa3hvp
	 MgZHLtkQpsQZWqS4RlyXhWN+GVnYtFFVUJWK8FBAM14VOWWZZ3NpXmmwwZIM5qwTIgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732509;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gkutMRNAXvpGkH3qraLoqVuWwprfy8O9lQdmgNRT5ck=;
	b=EJNt+zco1n3dXMdkZvDUQkw6VdcXI7cCQYANckTgi0jNH5DVl2PbSxiU0w96D/dzeYs9
	 JY6Rj38PG9V+DE47eOw7cR+JaSSf/hjyEz72XHSnUrLotSGhqiWjPaKWBfayCop58EUNa
	 8ecUh/a9Wm71cBpgfvdGHIQtl9RTVT4ZP5r1pqGMYiaUjehjseEJn0WZCamoV8BgyOUJC
	 ZDg1CMBCmcM3wgGvMaT7vL80TDoi40KWJ4B8Qc6EX9+Z8Zx53wmUhoWTYSPXkcx8wjsov
	 V72LDy718jljb93/74iSTrnrlrk7sRE9zyACEopw2E1MJaoOGvW6SQlKponzJyPSndA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxj62+et;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE55606A32D;
	Tue,  8 Dec 2026 12:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxj62+et
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 059401F0092B;
	Tue,  8 Dec 2026 12:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732508;
	bh=gkutMRNAXvpGkH3qraLoqVuWwprfy8O9lQdmgNRT5ck=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mxj62+et2jq4esARnRJKdc8kUv0u2HKnPzZSPzwwAzko+5qDjnPcUgK+/XEkdvGS8
	 Faj3lrWm+7tcjW55cZRWYQ8x++bEowgzUUnqu/BtoJmuT4eN5kTCFKwjoSyvW4HGDw
	 UmAHZxS7ANhA80yhDQ85PyWMpg33EQPkJJX3VyHzY0V76bZEHwt9PZOjzkq2/eUP6O
	 QmM0FDtHPzfzc+sFcE0DFioQVkLXy7o0jz2eR0N4Ix5cTG3Gaxrh0d1KjMZ3UTZe/e
	 Y2h2ByfirAOnztLvcPT9oxogfBCspGBqF9PIxyZ0cZXG0wr5I9Wb8KjFWRIzWwmfTE
	 y8GnTAarojbxA==
From: Hannes Reinecke <hare@kernel.org>
Date: Tue, 08 Dec 2026 13:21:08 +0100
Subject: [PATCH v8 06/15] nvme-keyring: add 'dhchap' key type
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
Message-Id: <20261208-dhchap-keyring-v4-v8-6-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
In-Reply-To: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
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
 linux-hardening@vger.kernel.org, Hannes Reinecke <hare@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=9586;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=Cbd9VZ/w8LPerBQ68THxCS9faoKPHtZ2/zktCsrghEc=;
 b=wACEhUgEkDbKY4w98jfKZCzP2Ox93Ho4WwE4HgdozXLjktgvEEiKxDHWVFqOvSDqHoqQlny1L
 X0MD342fp0mArwr/MFPZL17ZtvOMQXFMP4YeDmRST65c0JdwIRciefK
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

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 MAINTAINERS                          |   1 +
 drivers/nvme/common/Kconfig          |   6 +
 drivers/nvme/common/Makefile         |   2 +
 drivers/nvme/common/keytype_dhchap.c | 237 +++++++++++++++++++++++++++++++++++
 4 files changed, 246 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index c69ba4d35d7f3056daf9731b85630401288970c4..7f4634564016946dae908ef5552e2455819d408c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20052,6 +20052,7 @@ L:	linux-nvme@lists.infradead.org
 S:	Supported
 F:	drivers/nvme/common/auth.c
 F:	drivers/nvme/common/keyring.c
+F:	drivers/nvme/common/keytype-dhchap.c
 F:	drivers/nvme/common/keytype-psk.c
 F:	drivers/nvme/host/auth.c
 F:	drivers/nvme/target/auth.c
diff --git a/drivers/nvme/common/Kconfig b/drivers/nvme/common/Kconfig
index 6c93ecd984ba47dfb7b57cd2d0d4fc8f4062a2f6..b149c669f13210fa7029cc8a5e7c206365708689 100644
--- a/drivers/nvme/common/Kconfig
+++ b/drivers/nvme/common/Kconfig
@@ -10,6 +10,12 @@ config NVME_KEYTYPE_PSK
        select CRC32
        select NVME_KEYRING
 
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
index fbb1df8293cbb57af8a2c8af7ff7822de99bba84..c4b7454abe88cdb1db84ab9d45f130ea5e44f873 100644
--- a/drivers/nvme/common/Makefile
+++ b/drivers/nvme/common/Makefile
@@ -4,10 +4,12 @@ ccflags-y			+= -I$(src)
 
 obj-$(CONFIG_NVME_AUTH)		+= nvme-auth.o
 obj-$(CONFIG_NVME_KEYTYPE_PSK)	+= nvme-keytype-psk.o
+obj-$(CONFIG_NVME_KEYTYPE_DHCHAP) += nvme-keytype-dhchap.o
 obj-$(CONFIG_NVME_KEYRING)	+= nvme-keyring.o
 
 nvme-auth-y			+= auth.o
 nvme-keytype-psk-y		+= keytype_psk.o
+nvme-keytype-dhchap-y		+= keytype_dhchap.o
 nvme-keyring-y			+= keyring.o
 
 obj-$(CONFIG_NVME_AUTH_KUNIT_TEST) += tests/auth_kunit.o
diff --git a/drivers/nvme/common/keytype_dhchap.c b/drivers/nvme/common/keytype_dhchap.c
new file mode 100644
index 0000000000000000000000000000000000000000..8d00f2f754303fd6a3af5ce768bd70654c2ce05e
--- /dev/null
+++ b/drivers/nvme/common/keytype_dhchap.c
@@ -0,0 +1,237 @@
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
+	u8 version, hmac;
+
+	/* Limit the maximum size of a key to 1k to avoid overflow */
+	if (!prep->data || prep->datalen < 10 || prep->datalen > 1024) {
+		pr_debug("%s: Invalid key data length %lu",
+			 __func__, prep->datalen);
+		goto out_err;
+	}
+	data = kzalloc(prep->datalen + 1, GFP_KERNEL);
+	if (!data) {
+		ret = -ENOMEM;
+		goto out_err;
+	}
+	memcpy(data, prep->data, prep->datalen);
+	if (sscanf(data, "DHHC-%01hhu:%02hhu:%n",
+		   &version, &hmac, &offset) != 2 || offset != 10) {
+		pr_debug("%s: invalid key header\n", __func__);
+		goto out_free_data;
+	}
+
+	if (version != 1 || hmac > 3) {
+		pr_debug("%s: invalid key version\n", __func__);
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
+ * Returns the expected size of the key after base64 decoding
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
+	.flags          = KEY_TYPE_NET_DOMAIN,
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

