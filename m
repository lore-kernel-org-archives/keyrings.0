Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438936;
	b=1au0SCqpve1YWqmEYVj+iRawb50qmboLGya6b/o/L1YJ19aAEGnL/AmC6SsARk9XEwD8
	 WUALavRko2NeGKIsgPNzN1HhsBT+JizYpeLAxvOPGBQxUwRc4ZVN3fENiYBUG8sr/sCHM
	 Ip9u6LGv/3Z8Fx+u+70Hss0XpfQVZS2ryGAxeygX0U2zbZc8OhD4mY5yeFlJEMdKSPmlO
	 EVT4tXUIo8xg75v3T7JuB/puB3IVT3GQc5Sa8jiCNALTPrGvKJsg8gMYZmmc0/NXFeucq
	 WZINY9+IhHL/nxYZqWdCIovwwrDTbhFyYkHemXVVvduwHqvVKnjWF6xzkgPt6ULmvPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438936;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gk94uXi6c8mWEeHMwjuh9B73xqPBjk5Z3430Dwxn2kg=;
	b=rDzRd0hr/ovAG4aD7J1dVY/BPGRG/FUoNkDA9jdU2ikZJutgR/MTL3M+IKMEziTrYH4r
	 ZJMeDwnkllQAnzD3gQ8xbut19XHDHCAGFUxxcnYHldKnwDrzADbZ/rRnB/mSCyg3NiJjO
	 d0DktyVQoTtZA8pnpr6qM3Zk9igKhDQ0lH5Tx0L7lzVCq08kewVwC43x6DLSW4xsIg9Pc
	 ZGPexZNGoul2ILnwl9Fr4OYKqYYLc9wo6WMRXbY7hTqWHhwk0YoNNMmZSxD5k4cROEsY3
	 wMG8bnfDB+8mUGmJUpPDXxQZFo4PrEBmYOR7IEDZWwtuX9tJy3I8VSW5vUhKralkiIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKGlIpQw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A532606A320;
	Wed, 16 Dec 2026 16:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKGlIpQw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 492591F00936;
	Wed, 16 Dec 2026 16:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438936;
	bh=gk94uXi6c8mWEeHMwjuh9B73xqPBjk5Z3430Dwxn2kg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AKGlIpQwzhpE+TQ6Yv/kmeWOoo4Dw2Dgn9l/4Y4OBHPtxfcmHQEY3CB8/nn3/jch8
	 wAM861FleNOADW8CrdSFcYkWTqG/3NBfHIdiQQYrx+WiZTQuQGsInFiWfSx9/TOkuJ
	 bv1Fd3HzrmxP8B7hsGPwj35GLRJD3Jf7g2JGj0GOyX1ssl8/Dp8wg+i+dYdNqdKZ3B
	 y0owbSLJJhTKglQQ086HUStkZ/JTfYSrxxlUjNmu5O7C//M+JTnK56syGBoYYBFj1i
	 2Hhlt3sE4sLSQCuUK7hQQIVJE89WLc87xmL0uNWHNkiqfQWwQSz7r9hWzhlGS8AcRO
	 tPEzmA9dNI+ng==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 17:35:02 +0100
Subject: [PATCH v10 07/11] nvme-keyring: add 'dhchap' key type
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
Message-Id: <20261216-dhchap-keyring-v4-v10-7-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
In-Reply-To: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797438901; l=10804;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=wx6YL/ofRj69BygLOpe5RHL0V7Oyf12qrFRr9/DERQU=;
 b=IGQkYAJntYwMVnLfkC96MXbyb/hfLRfTZPtTXLpbsZm4gj/2Id+1+JHxaBb4fL3Tfgmk/bvPs
 9wDJ1GcImh+ByeySCsH0pIdm7j+vKM+43/yAsrPaHtsVFqlljrqpau8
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
 drivers/nvme/common/keytype-dhchap.c | 279 +++++++++++++++++++++++++++++++++++
 4 files changed, 288 insertions(+)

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
index f62b0080d8ab5ff5fc7ccde9e8d545a1ada5f388..45300dd6323acc70bdf667c45cc2a0b75f2d3909 100644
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
index 0000000000000000000000000000000000000000..6f775908a039a829550843bc5144b746ffd5d8be
--- /dev/null
+++ b/drivers/nvme/common/keytype-dhchap.c
@@ -0,0 +1,279 @@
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
+static void nvme_dhchap_psk_free_payload_rcu(struct rcu_head *head)
+{
+	struct user_key_payload *payload;
+
+	payload = container_of(head, struct user_key_payload, rcu);
+	kfree_sensitive(payload);
+}
+
+/*
+ * nvme_dhchap_psk_update - update DH-HMAC-CHAP key data
+ * @key: key to update
+ * @prep: preparsed payload of the new data
+ *
+ * Updates an DH-HMAC-CHAP key @key with the new key data
+ * from @prep. Similar to user_update(), but using the
+ * quotalen to reserve the payload.
+ */
+static int nvme_dhchap_psk_update(struct key *key, struct key_preparsed_payload *prep)
+{
+	struct user_key_payload *upayload = NULL;
+	int ret;
+
+	/*
+	 * Check the quota against the length of the key data,
+	 * excluding the 4 bytes of CRC and version and hmac bytes.
+	 */
+	ret = key_payload_reserve(key, prep->quotalen - 6);
+	if (ret < 0)
+		return ret;
+
+	/* attach the new data, displacing the old */
+	key->expiry = prep->expiry;
+	if (key_is_positive(key))
+		upayload = dereference_key_locked(key);
+	rcu_assign_keypointer(key, prep->payload.data[0]);
+	prep->payload.data[0] = NULL;
+
+	if (upayload)
+		call_rcu(&upayload->rcu, nvme_dhchap_psk_free_payload_rcu);
+	return ret;
+}
+
+static struct key_type nvme_dhchap_psk_key_type = {
+	.name           = "dhchap",
+	.preparse       = nvme_dhchap_psk_preparse,
+	.free_preparse  = user_free_preparse,
+	.instantiate    = generic_key_instantiate,
+	.update         = nvme_dhchap_psk_update,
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
+	rcu_barrier();
+}
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Hannes Reinecke <hare@suse.de>");
+MODULE_DESCRIPTION("NVMe DH-HMAC-CAP keytype implementation");
+module_init(nvme_keytype_dhchap_init);
+module_exit(nvme_keytype_dhchap_exit);

-- 
2.51.0

