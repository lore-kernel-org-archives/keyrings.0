Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586304;
	b=hDzlbr3+i/UxToRci3mvbmexFgaYw4zf7+DnJMtb0SzY2SN0xj+8YezNaZhfItc7TQU9
	 IOcigcK0UhUHbcgdHU6vHB4Fo9+qzWktCA+8TrFi4MrguVTeRcSd1iSbMKEi9sXrS4zz4
	 PXU1h3ASeZRpoWeVPsghFKDhhePQ4iVPQsTA25eifg3GeAorzt5iXJceQYK47AHtdqU/h
	 FWShz+kWgY2o7U5+1XaeXnL5RPhZDm+ElXzPSjIGX/Eag/aZ2ZAymIFWE7uFcmhz9A1Nt
	 uiiSQKqX55WwInthytwH6owiebGGQ36fYl6Jjmzn0AyOb6SMWeXvM5NzPiYiyQH8ILA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586304;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ozuDY/l3O4rSGUHF0ClB0p2yk84VlUyx2MhfCwzEbRs=;
	b=Kd8D+IAI/xzGLD3Mf98X2gqp4+1ImA/c9TAf6x0Zw9JAC//pToyHkLRfiQdCTg9BuLnQ
	 W26qseZFupjxLHxsEQ9hmQg6IKWh4vlvhy2fMyQAoko9K+dohRVluXuxD1d3JgmgwhU4c
	 gl1quLBFIh/HniIm35i/5ZZ0Sd/+yz+Mmq+fH5P2KmkJ6TCyl2asG/+emBzXO4LHC6THO
	 Q4LJtXWmtDyLIR8Rl1ML3naK1Pde/DgjAUcUWL7yOh67odkyHVdSRiLzt7pcfmXOq1tJ9
	 Swb+QfBh+lIKdg0KaE5DNC4Dy4163/VwXOOZb+mhqkXO1TzB8d9TII4o79IAebOK0pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PN9EYWEW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8F6606A32D;
	Fri, 18 Dec 2026 09:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PN9EYWEW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D97B31F000DA;
	Fri, 18 Dec 2026 09:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586303;
	bh=ozuDY/l3O4rSGUHF0ClB0p2yk84VlUyx2MhfCwzEbRs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PN9EYWEWvSYo84fE8cx2KhkkYBIH9/xDrZp3Q8za+Z5sxW1zDxZbm6mVhVU81V7x3
	 tAMU1wE+Dwr9pnzuY3ar3Byzz3ZJxKz2meIYiWipt8z8zmqefW3J1XqaruPt2PW6qW
	 YciRrisv6l1dU6Z31iasPehts01xpq/J/yzDU/DwTITXyCC4ciV/rNdfSoCA1CbYWo
	 wo5mykAZLT3zI+VmpfIoTSlvT+3rJI5hUtbbjZMAJVFV10zAPuS3pV1HM0cCPCT70X
	 TrJpFxOXhL29tI6CnD91E3hBqvuupczj9CjYfZjskb3Lg+1b0gZ+nzkLOQmq5WvvnG
	 aeCosLG54jkzQ==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 10:30:43 +0100
Subject: [PATCH v10 08/11] nvme-auth: switch to use 'struct key'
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
Message-Id: <20261218-dhchap-keyring-v4-v10-8-12bb3090bc9a@kernel.org>
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797586262; l=27707;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=nWGOH4k8aMisCuXfBaYm7K+I1aCIHTUULlhrpwHejOE=;
 b=s04Hr1fDP4QBuQY6seaW+nGkRRPkh1toKb60N6/zXdcyNZP+BsI5vDDH4sfN6prYBA0+shBz6
 8zmRpy26YvCB6arZGP1CtfYIzsKPmDb1FYja8397fCgzfs78p3Ym1+J
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

The current implementation of using internal 'struct nvme_dhchap_key'
definitions is quite awkward as we have to specify the encoded key on
the commandline or writing the key into the sysfs attributes.
To support pre-populated keys it is easier if we can reference keys
from the keystore, as then keys can have a lifetime independent from
nvme connections.
This patch converts the code to use the new key type 'dhchap', and
use 'struct key' when initiating the authentication.
With that we can drop the now unused 'struct nvme_dhchap_key'.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/common/Kconfig          |   1 +
 drivers/nvme/common/auth.c           | 197 ++++++++++++++---------------------
 drivers/nvme/common/keytype-dhchap.c | 103 ++++++++++++++++--
 drivers/nvme/host/Kconfig            |   1 -
 drivers/nvme/host/auth.c             |  52 ++++++---
 drivers/nvme/host/nvme.h             |   4 +-
 drivers/nvme/host/sysfs.c            |  32 +++---
 drivers/nvme/target/auth.c           |  67 +++++++-----
 drivers/nvme/target/configfs.c       |   4 +-
 drivers/nvme/target/nvmet.h          |   8 +-
 include/linux/nvme-auth.h            |  16 +--
 include/linux/nvme-keyring.h         |  20 ++++
 12 files changed, 299 insertions(+), 206 deletions(-)

diff --git a/drivers/nvme/common/Kconfig b/drivers/nvme/common/Kconfig
index 8317e7185b9ee4305c984acfe9c9bac13b192191..b19090218066484afada4c177d36f9727028959e 100644
--- a/drivers/nvme/common/Kconfig
+++ b/drivers/nvme/common/Kconfig
@@ -22,6 +22,7 @@ config NVME_AUTH
 	select CRYPTO_DH_RFC7919_GROUPS
 	select CRYPTO_LIB_SHA256
 	select CRYPTO_LIB_SHA512
+	select NVME_KEYTYPE_DHCHAP
 
 config NVME_AUTH_KUNIT_TEST
 	tristate "KUnit tests for NVMe authentication" if !KUNIT_ALL_TESTS
diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
index 02ce7b577ef6442bfe2babcf4a5b4de2d8bc9a1e..5e2bed728d848dd2a81eebd00cee13a505b98ba1 100644
--- a/drivers/nvme/common/auth.c
+++ b/drivers/nvme/common/auth.c
@@ -13,6 +13,8 @@
 #include <crypto/sha2.h>
 #include <linux/nvme.h>
 #include <linux/nvme-auth.h>
+#include <linux/nvme-keyring.h>
+#include <keys/user-type.h>
 
 static u32 nvme_dhchap_seqnum;
 static DEFINE_MUTEX(nvme_dhchap_mutex);
@@ -138,89 +140,29 @@ size_t nvme_auth_hmac_hash_len(u8 hmac_id)
 }
 EXPORT_SYMBOL_GPL(nvme_auth_hmac_hash_len);
 
-u32 nvme_auth_key_struct_size(u32 key_len)
-{
-	struct nvme_dhchap_key key;
-
-	return struct_size(&key, key, key_len);
-}
-EXPORT_SYMBOL_GPL(nvme_auth_key_struct_size);
-
-struct nvme_dhchap_key *nvme_auth_extract_key(const char *secret, u8 key_hash)
+/**
+ * nvme_auth_extract_key - extract the DH-HMAC-CHAP key
+ *
+ * @secret: key data
+ * @secret_len: length of @secret
+ *
+ * Extracts a dhchap key from @secret.
+ *
+ * Returns the dhchap key or an error pointer on failure.
+ */
+struct key *nvme_auth_extract_key(const char *secret, size_t secret_len)
 {
-	struct nvme_dhchap_key *key;
-	const char *p;
-	u32 crc;
-	int ret, key_len;
-	size_t allocated_len = strlen(secret);
-
-	/* Secret might be affixed with a ':' */
-	p = strrchr(secret, ':');
-	if (p)
-		allocated_len = p - secret;
-	key = nvme_auth_alloc_key(allocated_len, 0);
-	if (!key)
-		return ERR_PTR(-ENOMEM);
-
-	key_len = base64_decode(secret, allocated_len, key->key, true, BASE64_STD);
-	if (key_len < 0) {
-		pr_debug("base64 key decoding error %d\n",
-			 key_len);
-		ret = key_len;
-		goto out_free_key;
-	}
-
-	if (key_len != 36 && key_len != 52 &&
-	    key_len != 68) {
-		pr_err("Invalid key len %d\n", key_len);
-		ret = -EINVAL;
-		goto out_free_key;
-	}
-
-	/* The last four bytes is the CRC in little-endian format */
-	key_len -= 4;
-	/*
-	 * The linux implementation doesn't do pre- and post-increments,
-	 * so we have to do it manually.
-	 */
-	crc = ~crc32(~0, key->key, key_len);
+	struct key *key;
 
-	if (get_unaligned_le32(key->key + key_len) != crc) {
-		pr_err("key crc mismatch (key %08x, crc %08x)\n",
-		       get_unaligned_le32(key->key + key_len), crc);
-		ret = -EKEYREJECTED;
-		goto out_free_key;
+	key = nvme_dhchap_psk_create(secret, secret_len);
+	if (!IS_ERR(key)) {
+		pr_debug("generated dhchap key %s\n",
+			 key->description);
 	}
-	key->len = key_len;
-	key->hash = key_hash;
 	return key;
-out_free_key:
-	nvme_auth_free_key(key);
-	return ERR_PTR(ret);
 }
 EXPORT_SYMBOL_GPL(nvme_auth_extract_key);
 
-struct nvme_dhchap_key *nvme_auth_alloc_key(u32 len, u8 hash)
-{
-	u32 num_bytes = nvme_auth_key_struct_size(len);
-	struct nvme_dhchap_key *key = kzalloc(num_bytes, GFP_KERNEL);
-
-	if (key) {
-		key->len = len;
-		key->hash = hash;
-	}
-	return key;
-}
-EXPORT_SYMBOL_GPL(nvme_auth_alloc_key);
-
-void nvme_auth_free_key(struct nvme_dhchap_key *key)
-{
-	if (!key)
-		return;
-	kfree_sensitive(key);
-}
-EXPORT_SYMBOL_GPL(nvme_auth_free_key);
-
 /*
  * Start computing an HMAC value, given the algorithm ID and raw key.
  *
@@ -340,11 +282,13 @@ static int nvme_auth_hash(u8 hmac_id, const u8 *data, size_t data_len, u8 *out)
  * Returns: length of @transformed_secret on success, a negative error code
  * otherwise.
  */
-int nvme_auth_transform_key(const struct nvme_dhchap_key *key, const char *nqn,
+int nvme_auth_transform_key(struct key *key, const char *nqn,
 			    u8 **transformed_secret)
 {
 	struct nvme_auth_hmac_ctx hmac;
-	u8 *key_data;
+	long key_len = 0;
+	u8 *transformed_data;
+	u8 *key_data, key_hash;
 	size_t transformed_len;
 	int ret;
 
@@ -352,28 +296,66 @@ int nvme_auth_transform_key(const struct nvme_dhchap_key *key, const char *nqn,
 		pr_warn("No key specified\n");
 		return -ENOKEY;
 	}
-	if (key->hash == 0) {
-		key_data = kzalloc(key->len, GFP_KERNEL);
-		if (!key_data)
-			return -ENOMEM;
-		memcpy(key_data, key->key, key->len);
-		*transformed_secret = key_data;
-		return key->len;
-	}
-	ret = nvme_auth_hmac_init(&hmac, key->hash, key->key, key->len);
-	if (ret)
+	down_read(&key->sem);
+	ret = nvme_dhchap_validate_key(key);
+	if (ret < 0) {
+		pr_warn("%s: key %08x invalid, error %d\n",
+			__func__, key_serial(key), ret);
+		up_read(&key->sem);
 		return ret;
-	transformed_len = nvme_auth_hmac_hash_len(key->hash);
-	key_data = kzalloc(transformed_len, GFP_KERNEL);
+	}
+	key_len = user_read(key, NULL, 0);
+	if (key_len <= 0) {
+		pr_warn("failed to get length from key %08x: error %ld\n",
+			key_serial(key), key_len);
+		up_read(&key->sem);
+		return key_len < 0 ? key_len : -ENOKEY;
+	}
+
+	key_data = kzalloc(key_len, GFP_KERNEL);
 	if (!key_data) {
-		memzero_explicit(&hmac, sizeof(hmac));
+		up_read(&key->sem);
 		return -ENOMEM;
 	}
+	ret = user_read(key, (char *)key_data, key_len);
+	key_hash = nvme_dhchap_psk_hash(key);
+	up_read(&key->sem);
+	if (ret != key_len) {
+		if (ret < 0) {
+			pr_warn("failed to read from key %08x: error %d\n",
+				key_serial(key), ret);
+		} else {
+			pr_warn("only read %d of %ld bytes from key %08x\n",
+				ret, key_len, key_serial(key));
+			ret = -ENOKEY;
+		}
+		goto out_free_data;
+	}
+	if (key_hash == 0) {
+		*transformed_secret = key_data;
+		return key_len;
+	}
+
+	transformed_len = nvme_auth_hmac_hash_len(key_hash);
+	transformed_data = kzalloc(transformed_len, GFP_KERNEL);
+	if (!transformed_data) {
+		ret = -ENOMEM;
+		goto out_free_data;
+	}
+
+	ret = nvme_auth_hmac_init(&hmac, key_hash, key_data, key_len);
+	if (ret) {
+		kfree_sensitive(transformed_data);
+		goto out_free_data;
+	}
 	nvme_auth_hmac_update(&hmac, nqn, strlen(nqn));
 	nvme_auth_hmac_update(&hmac, "NVMe-over-Fabrics", 17);
-	nvme_auth_hmac_final(&hmac, key_data);
-	*transformed_secret = key_data;
-	return transformed_len;
+	nvme_auth_hmac_final(&hmac, transformed_data);
+	*transformed_secret = transformed_data;
+	ret = transformed_len;
+out_free_data:
+	kfree_sensitive(key_data);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(nvme_auth_transform_key);
 
@@ -511,33 +493,6 @@ int nvme_auth_gen_session_key(struct crypto_kpp *dh_tfm,
 }
 EXPORT_SYMBOL_GPL(nvme_auth_gen_session_key);
 
-int nvme_auth_parse_key(const char *secret, struct nvme_dhchap_key **ret_key)
-{
-	struct nvme_dhchap_key *key;
-	u8 key_hash;
-	int offset = 0;
-
-	if (!secret) {
-		*ret_key = NULL;
-		return 0;
-	}
-
-	if (sscanf(secret, "DHHC-1:%hhd:%n", &key_hash, &offset) != 1 ||
-	    !offset)
-		return -EINVAL;
-
-	/* Pass in the secret without the 'DHHC-1:XX:' prefix */
-	key = nvme_auth_extract_key(secret + offset, key_hash);
-	if (IS_ERR(key)) {
-		*ret_key = NULL;
-		return PTR_ERR(key);
-	}
-
-	*ret_key = key;
-	return 0;
-}
-EXPORT_SYMBOL_GPL(nvme_auth_parse_key);
-
 /**
  * nvme_auth_generate_psk - Generate a PSK for TLS
  * @hmac_id: Hash function identifier
diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/keytype-dhchap.c
index d282d327091a93f8acfefc091d850563b47668c5..04162c913d34119764e9d8baa7b84e6272b02de5 100644
--- a/drivers/nvme/common/keytype-dhchap.c
+++ b/drivers/nvme/common/keytype-dhchap.c
@@ -207,14 +207,6 @@ static long nvme_dhchap_psk_read(const struct key *key,
 	return ret;
 }
 
-static void nvme_dhchap_psk_free_payload_rcu(struct rcu_head *head)
-{
-	struct user_key_payload *payload;
-
-	payload = container_of(head, struct user_key_payload, rcu);
-	kfree_sensitive(payload);
-}
-
 static struct key_type nvme_dhchap_psk_key_type = {
 	.name           = "dhchap",
 	.preparse       = nvme_dhchap_psk_preparse,
@@ -227,6 +219,101 @@ static struct key_type nvme_dhchap_psk_key_type = {
 	.read           = nvme_dhchap_psk_read,
 };
 
+/**
+ * nvme_dhchap_validate_key - validate a DH-HMAC-CHAP key
+ * @key: key to validate
+ *
+ * Checks if @key is safe to use and a valid DH-HMAC-CHAP key.
+ * @key must be locked when calling this function.
+ *
+ * Returns: 0 if @key is valid or an error code otherwise.
+ */
+int nvme_dhchap_validate_key(struct key *key)
+{
+	int ret = -ENOKEY;
+
+	if (!key)
+		return -ENOKEY;
+	if (key_is_positive(key))
+		ret = key_validate(key);
+	if (!ret && key->type != &nvme_dhchap_psk_key_type)
+		ret = -EKEYREJECTED;
+	return ret;
+}
+EXPORT_SYMBOL_GPL(nvme_dhchap_validate_key);
+
+/**
+ * nvme_dhchap_psk_create - Create DH-HMAC-CHAP key
+ * @data: Key data
+ * @data_len: Length of @data
+ *
+ * Creates a new DH-HMAC-CHAP key with a random UUID as the key identity.
+ * Returns the new key or an error pointer on failure.
+ */
+struct key *nvme_dhchap_psk_create(const char *data, size_t data_len)
+{
+	struct key *key = ERR_PTR(-ENOKEY);
+	const struct cred *cred = current_cred();
+	char *description;
+	key_ref_t keyref;
+	uuid_t key_uuid;
+	int ret;
+
+	if (data == NULL || !data_len)
+		return ERR_PTR(-EINVAL);
+
+	generate_random_uuid(key_uuid.b);
+	description = kasprintf(GFP_KERNEL, "%pU", &key_uuid);
+	if (!description)
+		return ERR_PTR(-ENOMEM);
+
+	key = key_alloc(&nvme_dhchap_psk_key_type, description,
+			GLOBAL_ROOT_UID, GLOBAL_ROOT_GID, cred, 0,
+			KEY_ALLOC_NOT_IN_QUOTA, NULL);
+	if (IS_ERR(key)) {
+		pr_warn("failed to create dhchap psk '%s', error %ld\n",
+			description, PTR_ERR(keyref));
+		goto out_free;
+	}
+
+	/* instantiate it and link it into the target keyring */
+	ret = key_instantiate_and_link(key, data, data_len, NULL, NULL);
+	if (ret < 0) {
+		pr_warn("instantiate dhchap psk '%s' failed, error %ld\n",
+			description, PTR_ERR(keyref));
+		key_put(key);
+		key = ERR_PTR(ret);
+	} else {
+		pr_debug("generated dhchap psk %08x\n", key_serial(key));
+	}
+out_free:
+	kfree(description);
+
+	return key;
+}
+EXPORT_SYMBOL_GPL(nvme_dhchap_psk_create);
+
+/**
+ * nvme_dhchap_psk_hash - return the hmac number
+ * @key: key to use
+ *
+ * Returns the encoded HMAC value from @key.
+ * @key must be validated and locked when calling
+ * this function.
+ */
+u8 nvme_dhchap_psk_hash(struct key *key)
+{
+	const struct user_key_payload *upayload;
+	u8 hmac;
+
+	if (!key)
+		return 0;
+	upayload = user_key_payload_locked(key);
+	hmac = upayload->data[upayload->datalen + 5];
+	return hmac;
+}
+EXPORT_SYMBOL_GPL(nvme_dhchap_psk_hash);
+
 static int __init nvme_keytype_dhchap_init(void)
 {
 	return register_key_type(&nvme_dhchap_psk_key_type);
diff --git a/drivers/nvme/host/Kconfig b/drivers/nvme/host/Kconfig
index 31974c7dd20c9174961eac91e3823e939d325daa..6d350ef617bfb47770ebce48c3abb25a4b6a4c8c 100644
--- a/drivers/nvme/host/Kconfig
+++ b/drivers/nvme/host/Kconfig
@@ -115,7 +115,6 @@ config NVME_HOST_AUTH
 	bool "NVMe over Fabrics In-Band Authentication in host side"
 	depends on NVME_CORE
 	select NVME_AUTH
-	select NVME_KEYRING
 	help
 	  This provides support for NVMe over Fabrics In-Band Authentication in
 	  host side.
diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
index 295e0a9533c8995c32781324650d73b6bfedbf13..bec593cba7cd70c1abd775eea30f1c3fbddf1362 100644
--- a/drivers/nvme/host/auth.c
+++ b/drivers/nvme/host/auth.c
@@ -1032,22 +1032,34 @@ static void nvme_ctrl_auth_work(struct work_struct *work)
 int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 {
 	struct nvme_dhchap_queue_context *chap;
+	const char *secret;
+	size_t secret_len;
 	int i, ret;
 
 	mutex_init(&ctrl->dhchap_auth_mutex);
 	INIT_WORK(&ctrl->dhchap_auth_work, nvme_ctrl_auth_work);
 	if (!ctrl->opts)
 		return 0;
-	ret = nvme_auth_parse_key(ctrl->opts->dhchap_secret, &ctrl->host_key);
-	if (ret)
-		return ret;
-	ret = nvme_auth_parse_key(ctrl->opts->dhchap_ctrl_secret,
-				  &ctrl->ctrl_key);
-	if (ret)
-		goto err_free_dhchap_secret;
-
-	if (!ctrl->opts->dhchap_secret && !ctrl->opts->dhchap_ctrl_secret)
-		return 0;
+	secret = ctrl->opts->dhchap_secret;
+	secret_len = secret ? strlen(secret) : 0;
+	if (secret_len) {
+		ctrl->host_key = nvme_auth_extract_key(secret, secret_len);
+		if (IS_ERR(ctrl->host_key)) {
+			ret = PTR_ERR(ctrl->host_key);
+			ctrl->host_key = NULL;
+			return ret;
+		}
+	}
+	secret = ctrl->opts->dhchap_ctrl_secret;
+	secret_len = secret ? strlen(secret) : 0;
+	if (ctrl->host_key && secret_len) {
+		ctrl->ctrl_key = nvme_auth_extract_key(secret, secret_len);
+		if (IS_ERR(ctrl->ctrl_key)) {
+			ret = PTR_ERR(ctrl->ctrl_key);
+			ctrl->ctrl_key = NULL;
+			goto err_free_dhchap_secret;
+		}
+	}
 
 	ctrl->dhchap_ctxs = kvzalloc_objs(*chap, ctrl_max_dhchaps(ctrl));
 	if (!ctrl->dhchap_ctxs) {
@@ -1065,11 +1077,17 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 
 	return 0;
 err_free_dhchap_ctrl_secret:
-	nvme_auth_free_key(ctrl->ctrl_key);
-	ctrl->ctrl_key = NULL;
+	if (ctrl->ctrl_key) {
+		key_invalidate(ctrl->ctrl_key);
+		key_put(ctrl->ctrl_key);
+		ctrl->ctrl_key = NULL;
+	}
 err_free_dhchap_secret:
-	nvme_auth_free_key(ctrl->host_key);
-	ctrl->host_key = NULL;
+	if (ctrl->host_key) {
+		key_invalidate(ctrl->host_key);
+		key_put(ctrl->host_key);
+		ctrl->host_key = NULL;
+	}
 	return ret;
 }
 EXPORT_SYMBOL_GPL(nvme_auth_init_ctrl);
@@ -1090,11 +1108,13 @@ void nvme_auth_free(struct nvme_ctrl *ctrl)
 		kvfree(ctrl->dhchap_ctxs);
 	}
 	if (ctrl->host_key) {
-		nvme_auth_free_key(ctrl->host_key);
+		key_invalidate(ctrl->host_key);
+		key_put(ctrl->host_key);
 		ctrl->host_key = NULL;
 	}
 	if (ctrl->ctrl_key) {
-		nvme_auth_free_key(ctrl->ctrl_key);
+		key_invalidate(ctrl->ctrl_key);
+		key_put(ctrl->ctrl_key);
 		ctrl->ctrl_key = NULL;
 	}
 }
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 2543e52d6358a635623fab925167bea7ac4a24a2..434e3612c996a969075aa5844c51906c605e6f56 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -461,8 +461,8 @@ struct nvme_ctrl {
 	struct work_struct dhchap_auth_work;
 	struct mutex dhchap_auth_mutex;
 	struct nvme_dhchap_queue_context *dhchap_ctxs;
-	struct nvme_dhchap_key *host_key;
-	struct nvme_dhchap_key *ctrl_key;
+	struct key *host_key;
+	struct key *ctrl_key;
 	u16 transaction;
 #endif
 	key_serial_t tls_pskid;
diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 13f3229b36a5319f5cd66cbe662a3234df06f9a4..76692a000023b1484e13858f0de3a0f39f7beb86 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -830,27 +830,25 @@ static ssize_t dhchap_secret_store(struct device *dev,
 {
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
 	struct nvmf_ctrl_options *opts = ctrl->opts;
+	struct key *host_key = NULL;
 	char *dhchap_secret;
 
 	if (!ctrl->opts->dhchap_secret)
 		return -EINVAL;
 	if (count < 7)
 		return -EINVAL;
-	if (memcmp(buf, "DHHC-1:", 7))
-		return -EINVAL;
 
 	dhchap_secret = kzalloc(count + 1, GFP_KERNEL);
 	if (!dhchap_secret)
 		return -ENOMEM;
 	memcpy(dhchap_secret, buf, count);
 	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
-		struct nvme_dhchap_key *key, *host_key;
-		int ret;
+		struct key *key;
 
-		ret = nvme_auth_parse_key(dhchap_secret, &key);
-		if (ret) {
+		key = nvme_auth_extract_key(dhchap_secret, count);
+		if (IS_ERR(key)) {
 			kfree_sensitive(dhchap_secret);
-			return ret;
+			return PTR_ERR(key);
 		}
 		kfree_sensitive(opts->dhchap_secret);
 		nvme_auth_stop(ctrl);
@@ -859,7 +857,6 @@ static ssize_t dhchap_secret_store(struct device *dev,
 		mutex_lock(&ctrl->dhchap_auth_mutex);
 		ctrl->host_key = key;
 		mutex_unlock(&ctrl->dhchap_auth_mutex);
-		nvme_auth_free_key(host_key);
 	} else {
 		kfree_sensitive(dhchap_secret);
 		nvme_auth_stop(ctrl);
@@ -869,6 +866,10 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
 	flush_work(&ctrl->dhchap_auth_work);
 
+	if (host_key) {
+		key_invalidate(host_key);
+		key_put(host_key);
+	}
 	return count;
 }
 
@@ -890,6 +891,7 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 {
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
 	struct nvmf_ctrl_options *opts = ctrl->opts;
+	struct key *ctrl_key = NULL;
 	char *dhchap_secret;
 
 	if (!ctrl->opts->dhchap_ctrl_secret)
@@ -904,13 +906,12 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 		return -ENOMEM;
 	memcpy(dhchap_secret, buf, count);
 	if (strcmp(dhchap_secret, opts->dhchap_ctrl_secret)) {
-		struct nvme_dhchap_key *key, *ctrl_key;
-		int ret;
+		struct key *key;
 
-		ret = nvme_auth_parse_key(dhchap_secret, &key);
-		if (ret) {
+		key = nvme_auth_extract_key(dhchap_secret, count);
+		if (IS_ERR(key)) {
 			kfree_sensitive(dhchap_secret);
-			return ret;
+			return PTR_ERR(key);
 		}
 		kfree_sensitive(opts->dhchap_ctrl_secret);
 		nvme_auth_stop(ctrl);
@@ -919,7 +920,6 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 		mutex_lock(&ctrl->dhchap_auth_mutex);
 		ctrl->ctrl_key = key;
 		mutex_unlock(&ctrl->dhchap_auth_mutex);
-		nvme_auth_free_key(ctrl_key);
 	} else {
 		kfree_sensitive(dhchap_secret);
 		nvme_auth_stop(ctrl);
@@ -929,6 +929,10 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
 	flush_work(&ctrl->dhchap_auth_work);
 
+	if (ctrl_key) {
+		key_invalidate(ctrl_key);
+		key_put(ctrl_key);
+	}
 	return count;
 }
 
diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index 150818d7009d8c2fca96e12fd54fdc1cb6b68882..6457ad2adfa0f8fa7f018bc02520747475f15b38 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -150,7 +150,10 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
 	int ret = 0;
 	struct nvmet_host_link *p;
 	struct nvmet_host *host = NULL;
-	struct nvme_dhchap_key *host_key, *ctrl_key = NULL;
+	struct key *host_key, *ctrl_key = NULL;
+#ifdef CONFIG_NVME_TARGET_AUTH_DEBUG
+	u8 host_hash, ctrl_hash;
+#endif
 
 	down_read(&nvmet_config_sem);
 	if (nvmet_is_disc_subsys(ctrl->subsys))
@@ -188,42 +191,54 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
 		goto out_unlock;
 	}
 
-	/*
-	 * Skip the 'DHHC-1:XX:' prefix. Keep the old keys until the new ones
-	 * are there: a controller without a host key needs no authentication.
-	 */
-	host_key = nvme_auth_extract_key(host->dhchap_secret +
-					 host->dhchap_key_offset,
-					 host->dhchap_key_hash);
+	host_key = nvme_auth_extract_key(host->dhchap_secret,
+					 strlen(host->dhchap_secret));
 	if (IS_ERR(host_key)) {
 		ret = NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
 		goto out_unlock;
 	}
 	if (host->dhchap_ctrl_secret) {
-		ctrl_key = nvme_auth_extract_key(host->dhchap_ctrl_secret +
-						 host->dhchap_ctrl_key_offset,
-						 host->dhchap_ctrl_key_hash);
+		ctrl_key = nvme_auth_extract_key(host->dhchap_ctrl_secret,
+						 strlen(host->dhchap_ctrl_secret));
 		if (IS_ERR(ctrl_key)) {
-			nvme_auth_free_key(host_key);
+			if (host_key) {
+				key_invalidate(host_key);
+				key_put(host_key);
+			}
 			ret = NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
 			goto out_unlock;
 		}
 	}
-	nvme_auth_free_key(ctrl->host_key);
+	if (ctrl->host_key) {
+		key_invalidate(ctrl->host_key);
+		key_put(ctrl->host_key);
+	}
 	ctrl->host_key = host_key;
-	nvme_auth_free_key(ctrl->ctrl_key);
+	if (ctrl->ctrl_key) {
+		key_invalidate(ctrl->ctrl_key);
+		key_put(ctrl->ctrl_key);
+	}
 	ctrl->ctrl_key = ctrl_key;
 	ctrl->shash_id = host->dhchap_hash_id;
 #ifdef CONFIG_NVME_TARGET_AUTH_DEBUG
-	pr_debug("%s: using hash %s key %*ph\n", __func__,
-		 ctrl->host_key->hash > 0 ?
-		 nvme_auth_hmac_name(ctrl->host_key->hash) : "none",
-		 (int)ctrl->host_key->len, ctrl->host_key->key);
-	if (ctrl->ctrl_key)
-		pr_debug("%s: using ctrl hash %s key %*ph\n", __func__,
-			 ctrl->ctrl_key->hash > 0 ?
-			 nvme_auth_hmac_name(ctrl->ctrl_key->hash) : "none",
-			 (int)ctrl->ctrl_key->len, ctrl->ctrl_key->key);
+	if (ctrl->host_key) {
+		down_read(&ctrl->host_key->sem);
+		host_hash = nvme_dhchap_psk_hash(ctrl->host_key);
+		pr_debug("%s: using hash %s key %u\n", __func__,
+			 host_hash > 0 ?
+			 nvme_auth_hmac_name(host_hash) : "none",
+			 key_serial(ctrl->host_key));
+		up_read(&ctrl->host_key->sem);
+	}
+	if (ctrl->ctrl_key) {
+		down_read(&ctrl->ctrl_key->sem);
+		ctrl_hash = nvme_dhchap_psk_hash(ctrl->ctrl_key);
+		pr_debug("%s: using ctrl hash %s key %u\n", __func__,
+			 ctrl_hash > 0 ?
+			 nvme_auth_hmac_name(ctrl_hash) : "none",
+			 key_serial(ctrl->ctrl_key));
+		up_read(&ctrl->ctrl_key->sem);
+	}
 #endif
 out_unlock:
 	up_read(&nvmet_config_sem);
@@ -263,11 +278,13 @@ void nvmet_destroy_auth(struct nvmet_ctrl *ctrl)
 	ctrl->dh_key = NULL;
 
 	if (ctrl->host_key) {
-		nvme_auth_free_key(ctrl->host_key);
+		key_invalidate(ctrl->host_key);
+		key_put(ctrl->host_key);
 		ctrl->host_key = NULL;
 	}
 	if (ctrl->ctrl_key) {
-		nvme_auth_free_key(ctrl->ctrl_key);
+		key_invalidate(ctrl->ctrl_key);
+		key_put(ctrl->ctrl_key);
 		ctrl->ctrl_key = NULL;
 	}
 #ifdef CONFIG_NVME_TARGET_TCP_TLS
diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index 27c50fa533e70e443a2eb3fed5e31e730fb0ce3c..ff3a8d74de59966952a3991542077feebae10770 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -2234,7 +2234,7 @@ static struct config_group nvmet_ports_group;
 static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
 		char *page)
 {
-	u8 *dhchap_secret;
+	char *dhchap_secret;
 	ssize_t ret;
 
 	down_read(&nvmet_config_sem);
@@ -2267,7 +2267,7 @@ CONFIGFS_ATTR(nvmet_host_, dhchap_key);
 static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
 		char *page)
 {
-	u8 *dhchap_secret = to_host(item)->dhchap_ctrl_secret;
+	char *dhchap_secret = to_host(item)->dhchap_ctrl_secret;
 	ssize_t ret;
 
 	down_read(&nvmet_config_sem);
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index e33884a81efc9f96cdc5d0120e0701f06ce7d873..1dfdac159dab044566aac47862665784feddec0a 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -309,8 +309,8 @@ struct nvmet_ctrl {
 	bool			pi_support;
 	bool			concat;
 #ifdef CONFIG_NVME_TARGET_AUTH
-	struct nvme_dhchap_key	*host_key;
-	struct nvme_dhchap_key	*ctrl_key;
+	struct key		*host_key;
+	struct key		*ctrl_key;
 	u8			shash_id;
 	struct crypto_kpp	*dh_tfm;
 	u8			dh_gid;
@@ -399,8 +399,8 @@ static inline struct nvmet_subsys *namespaces_to_subsys(
 
 struct nvmet_host {
 	struct config_group	group;
-	u8			*dhchap_secret;
-	u8			*dhchap_ctrl_secret;
+	char			*dhchap_secret;
+	char			*dhchap_ctrl_secret;
 	int			dhchap_key_offset;
 	int			dhchap_ctrl_key_offset;
 	u8			dhchap_key_hash;
diff --git a/include/linux/nvme-auth.h b/include/linux/nvme-auth.h
index 1c5ce635b169dd0747c1344e9adcc14839776cd1..ac618b82585ec8d81f1aa92823821488eba32a32 100644
--- a/include/linux/nvme-auth.h
+++ b/include/linux/nvme-auth.h
@@ -9,12 +9,6 @@
 #include <crypto/kpp.h>
 #include <crypto/sha2.h>
 
-struct nvme_dhchap_key {
-	size_t len;
-	u8 hash;
-	u8 key[] __counted_by(len);
-};
-
 u32 nvme_auth_get_seqnum(void);
 const char *nvme_auth_dhgroup_name(u8 dhgroup_id);
 const char *nvme_auth_dhgroup_kpp(u8 dhgroup_id);
@@ -37,13 +31,9 @@ void nvme_auth_hmac_update(struct nvme_auth_hmac_ctx *hmac, const u8 *data,
 			   size_t data_len);
 void nvme_auth_hmac_final(struct nvme_auth_hmac_ctx *hmac, u8 *out);
 
-u32 nvme_auth_key_struct_size(u32 key_len);
-struct nvme_dhchap_key *nvme_auth_extract_key(const char *secret, u8 key_hash);
-void nvme_auth_free_key(struct nvme_dhchap_key *key);
-struct nvme_dhchap_key *nvme_auth_alloc_key(u32 len, u8 hash);
-int nvme_auth_transform_key(const struct nvme_dhchap_key *key,
-			    const char *nqn, u8 **transformed_secret);
-int nvme_auth_parse_key(const char *secret, struct nvme_dhchap_key **ret_key);
+struct key *nvme_auth_extract_key(const char *secret, size_t secret_len);
+int nvme_auth_transform_key(struct key *key, const char *nqn,
+			    u8 **transformed_secret);
 int nvme_auth_augmented_challenge(u8 hmac_id, const u8 *skey, size_t skey_len,
 				  const u8 *challenge, u8 *aug, size_t hlen);
 int nvme_auth_gen_privkey(struct crypto_kpp *dh_tfm, u8 dh_gid);
diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
index 335526b4b53f88225f93b668a6a65fb3264f720f..3f6a89cf56ea14f1f281694de4888f3009ebd980 100644
--- a/include/linux/nvme-keyring.h
+++ b/include/linux/nvme-keyring.h
@@ -25,6 +25,25 @@ static inline int nvme_tls_psk_validate_key(struct key *key)
 	return -EKEYREJECTED;
 }
 #endif
+#if IS_ENABLED(CONFIG_NVME_KEYTYPE_DHCHAP)
+u8 nvme_dhchap_psk_hash(struct key *key);
+int nvme_dhchap_validate_key(struct key *key);
+struct key *nvme_dhchap_psk_create(const char *data, size_t data_len);
+#else
+static inline u8 nvme_dhchap_psk_hash(struct key *key)
+{
+	return 0;
+}
+static inline int nvme_dhchap_validate_key(struct key *key)
+{
+	return -EKEYREJECTED;
+}
+static inline struct key *nvme_dhchap_psk_create(const char *data,
+		size_t data_len)
+{
+	return ERR_PTR(-EOPNOTSUPP);
+}
+#endif
 #if IS_ENABLED(CONFIG_NVME_KEYRING)
 
 struct key *nvme_tls_psk_refresh(struct key *keyring,
@@ -35,6 +54,7 @@ key_serial_t nvme_tls_psk_default(struct key *keyring,
 
 key_serial_t nvme_keyring_id(void);
 int nvme_keyring_validate(struct key *keyring);
+
 #else
 static inline struct key *nvme_tls_psk_refresh(struct key *keyring,
 		const char *hostnqn, char *subnqn, u8 hmac_id,

-- 
2.51.0

