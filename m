Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422699;
	b=djs+AhBkoCEjBHGneXBJlXKs0zJ7fJQ8yIeK3yEewTq0QPbY/SraeJ7tuGWRRvNs/ZmD
	 6StmXDkETGalBX2bIXZMSMhAxJw5/qb1+4vbbHq985WrWAq2wy/B0gcwwbl4BG5h7MY00
	 kqxFZU5FVSu5L2d7tZ8jb+SB2afElVF74nLQ6mhSWsFoVjXc+KZba+ULP2GV8kNaJFaqX
	 PVh1GF5PKxJAGYZQ4NFXrdrLKO9FGuMQqEzLwhJ1KsTc9CYdy+kAjIR0DyjsIQ/YGQy43
	 ppZOd6dNqxo9C+SyWwIgvQLlpl9Y2POer6W1Usi7RoGl8PkFTydNABmmVjplgYejtqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422699;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JU5LVhXJ3EH7Kw3aBjO6BqgdBfsJIiv8b8l4KcynnhE=;
	b=QuZq/U4IWkXegTTNssM8viz92T7TDOOymzjY9/M0F9Hex+KZ4hPyu3u2k2R7vV9apWHm
	 2mSJ64L6LWNsQNI2JCJ4xKeCOkTCGjCO8yMGWS+arLunYAMj6Og23umzlV67o177t/uMK
	 Dl7AthEpM1xY8lPZxmuMO8vxr2asnHlG63nro3pHkJcpgBE6YTxv/XWE/yRWYe6jYh3ro
	 IBkJqpOJ/ACNxM98dJkvf4E7AvCoRudwOsdfdjJVmr8288aLE+lLc86xeDE2NYg1QF6MN
	 skdoiYk4U4nAG1FuX0ivtAYwYceN5kIocGh2W8a2fjc4WRb7tBPZ4WDOcsk+ojyv6jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afeWQJk+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4898606A692;
	Wed, 16 Dec 2026 12:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afeWQJk+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FA901F01562;
	Wed, 16 Dec 2026 12:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422699;
	bh=JU5LVhXJ3EH7Kw3aBjO6BqgdBfsJIiv8b8l4KcynnhE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=afeWQJk+b2Rk+ckZZ52wLx9secWE3cx/uCxbQDwkew9oICjplWqo1PutGl9iaO1ZL
	 H1PihGnTDTArzRAGng+yVnD40PPI7j5fWNQPcuY17XreY+4Y1g0kOQB3UFavhF0N4r
	 msQqbhZh9tGaDcsWseAJg0SI/qNr26KxFQes+u+X5ZrAbxBmT1QuliOGa26rr5iqx3
	 MHT6TWI3zvDAwTFrYihA1NMsaviuzMorLtiQJ/DkQp5oNp0FMMo63RBbLlKeRpa1vU
	 ss5ZoLiEISEF4zJbz2Yg/maIoxh4jYSK/STPSIzRY2B2XEQFZ/R0/vLT4YGQ8MnlWu
	 S2cnM+WwYbdiQ==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 13:04:10 +0100
Subject: [PATCH v9 10/11] nvmet-auth: parse dhchap key from configfs
 attribute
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
Message-Id: <20261216-dhchap-keyring-v4-v9-10-6fa48550137d@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422652; l=13538;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=Mj5yw3thDmTiI4M8mIgXotvw1mfcwvnxxCROK+5NQvQ=;
 b=Tj7G9wI97abSp4yqR6BluODKPTE6wUYp9Er5puqrDsJsxahlpLIFlzjoWMGUu2TWlzin8cGyE
 uu3TNWzYxDwDvdVsuTsbuPT2h14VrKET2tzh6Mo4uPx0mjC2F6TkHZw
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

Instead of passing around the raw key parse the key data
when writing to the configfs attributes and just get a reference
to that key when creating a controller.
When a new key is written into the configfs interfaces the old
key gets invalidated such that it'll be cleared out by garbage collection
once the last reference is dropped.
As this was the last user of nvme_auth_extract_key() drop the
now unused function.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/common/auth.c     |  23 -------
 drivers/nvme/target/auth.c     | 135 ++++++++++++++++++++++-------------------
 drivers/nvme/target/configfs.c |  78 +++++++++++++++++++-----
 drivers/nvme/target/nvmet.h    |   9 +--
 include/linux/nvme-auth.h      |   1 -
 5 files changed, 137 insertions(+), 109 deletions(-)

diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
index ce16e7bf0c0edb892386dda97aacca0e758d3324..48911b35b7bfb0148515d245b65bfca8168ee087 100644
--- a/drivers/nvme/common/auth.c
+++ b/drivers/nvme/common/auth.c
@@ -140,29 +140,6 @@ size_t nvme_auth_hmac_hash_len(u8 hmac_id)
 }
 EXPORT_SYMBOL_GPL(nvme_auth_hmac_hash_len);
 
-/**
- * nvme_auth_extract_key - extract the DH-HMAC-CHAP key
- *
- * @secret: key data
- * @secret_len: length of @secret
- *
- * Extracts a dhchap key from @secret.
- *
- * Returns the dhchap key or an error pointer on failure.
- */
-struct key *nvme_auth_extract_key(const char *secret, size_t secret_len)
-{
-	struct key *key;
-
-	key = nvme_dhchap_psk_create(secret, secret_len);
-	if (!IS_ERR(key)) {
-		pr_debug("generated dhchap key %s\n",
-			 key->description);
-	}
-	return key;
-}
-EXPORT_SYMBOL_GPL(nvme_auth_extract_key);
-
 /*
  * Start computing an HMAC value, given the algorithm ID and raw key.
  *
diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index d505b357d239c83a2b1292eaa7882559fabb2de1..6339ac3731cede2acd6efd13787cddce5f301e08 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -19,53 +19,62 @@
 
 #include "nvmet.h"
 
+static void nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
+				 struct key *new_key)
+{
+	struct key *old_key = NULL;
+
+	if (set_ctrl) {
+		if (host->dhchap_ctrl_key) {
+			old_key = host->dhchap_ctrl_key;
+			if (key_serial(old_key) == key_serial(new_key))
+				return;
+		}
+		host->dhchap_ctrl_key = key_get(new_key);
+	} else {
+		if (host->dhchap_key) {
+			old_key = host->dhchap_key;
+			if (key_serial(old_key) == key_serial(new_key))
+				return;
+		}
+		host->dhchap_key = key_get(new_key);
+	}
+	if (old_key) {
+		pr_debug("%s: invalidated %s key %08x\n", __func__,
+			 set_ctrl ? "ctrl" : "host", key_serial(old_key));
+		key_invalidate(old_key);
+		key_put(old_key);
+	}
+}
+
+void nvmet_auth_clear_key(struct nvmet_host *host)
+{
+	nvmet_auth_update_key(host, false, NULL);
+	nvmet_auth_update_key(host, true, NULL);
+}
+
 int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 		       bool set_ctrl)
 {
-	unsigned char key_hash;
-	char *dhchap_secret;
-	int offset = 0;
+	struct key *key;
+	size_t len;
 
-	if (!strlen(secret)) {
+	if (!secret || !strlen(secret)) {
 		down_write(&nvmet_config_sem);
-		if (set_ctrl) {
-			kfree(host->dhchap_ctrl_secret);
-			host->dhchap_ctrl_secret = NULL;
-			host->dhchap_ctrl_key_hash = 0;
-			host->dhchap_ctrl_key_offset = 0;
-		} else {
-			kfree(host->dhchap_secret);
-			host->dhchap_secret = NULL;
-			host->dhchap_key_hash = 0;
-			host->dhchap_key_offset = 0;
-		}
+		nvmet_auth_update_key(host, set_ctrl, NULL);
 		up_write(&nvmet_config_sem);
 		return 0;
 	}
-	if (sscanf(secret, "DHHC-1:%hhd:%n", &key_hash, &offset) != 1 ||
-	    !offset)
-		return -EINVAL;
-	if (key_hash > 3) {
-		pr_warn("Invalid DH-HMAC-CHAP hash id %d\n",
-			 key_hash);
-		return -EINVAL;
+	len = strcspn(secret, "\n");
+	key = nvme_dhchap_psk_create(secret, len);
+	if (IS_ERR(key)) {
+		pr_debug("%s: invalid key specification\n", __func__);
+		return PTR_ERR(key);
 	}
-	dhchap_secret = kstrdup(secret, GFP_KERNEL);
-	if (!dhchap_secret)
-		return -ENOMEM;
 	down_write(&nvmet_config_sem);
-	if (set_ctrl) {
-		kfree(host->dhchap_ctrl_secret);
-		host->dhchap_ctrl_secret = strim(dhchap_secret);
-		host->dhchap_ctrl_key_hash = key_hash;
-		host->dhchap_ctrl_key_offset = offset;
-	} else {
-		kfree(host->dhchap_secret);
-		host->dhchap_secret = strim(dhchap_secret);
-		host->dhchap_key_hash = key_hash;
-		host->dhchap_key_offset = offset;
-	}
+	nvmet_auth_update_key(host, set_ctrl, key);
 	up_write(&nvmet_config_sem);
+	key_put(key);
 	return 0;
 }
 
@@ -151,9 +160,6 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
 	struct nvmet_host_link *p;
 	struct nvmet_host *host = NULL;
 	struct key *host_key, *ctrl_key = NULL;
-#ifdef CONFIG_NVME_TARGET_AUTH_DEBUG
-	u8 host_hash, ctrl_hash;
-#endif
 
 	down_read(&nvmet_config_sem);
 	if (nvmet_is_disc_subsys(ctrl->subsys))
@@ -186,47 +192,48 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
 		goto out_unlock;
 	}
 
-	if (!host->dhchap_secret) {
+	if (!host->dhchap_key) {
 		pr_debug("No authentication provided\n");
 		goto out_unlock;
 	}
-
-	host_key = nvme_auth_extract_key(host->dhchap_secret,
-					 strlen(host->dhchap_secret));
-	if (IS_ERR(host_key)) {
+	host_key = key_get(host->dhchap_key);
+	down_read(&host_key->sem);
+	ret = nvme_dhchap_validate_key(host_key);
+	up_read(&host_key->sem);
+	if (ret) {
+		pr_warn("host key %08x invalid\n",
+			key_serial(host->dhchap_key));
+		key_put(host_key);
 		ret = NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
 		goto out_unlock;
 	}
-	if (host->dhchap_ctrl_secret) {
-		ctrl_key = nvme_auth_extract_key(host->dhchap_ctrl_secret,
-						 strlen(host->dhchap_ctrl_secret));
-		if (IS_ERR(ctrl_key)) {
-			key_invalidate(host_key);
+	if (host->dhchap_ctrl_key) {
+		ctrl_key = key_get(host->dhchap_ctrl_key);
+		down_read(&ctrl_key->sem);
+		ret = nvme_dhchap_validate_key(ctrl_key);
+		up_read(&ctrl_key->sem);
+		if (ret) {
+			pr_warn("ctrl key %08x invalid\n",
+				key_serial(host->dhchap_ctrl_key));
 			key_put(host_key);
+			key_put(ctrl_key);
 			ret = NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
 			goto out_unlock;
 		}
 	}
-	key_invalidate(ctrl->host_key);
 	key_put(ctrl->host_key);
 	ctrl->host_key = host_key;
-	key_invalidate(ctrl->ctrl_key);
 	key_put(ctrl->ctrl_key);
 	ctrl->ctrl_key = ctrl_key;
 	ctrl->shash_id = host->dhchap_hash_id;
 #ifdef CONFIG_NVME_TARGET_AUTH_DEBUG
-	host_hash = nvme_dhchap_psk_hash(ctrl->host_key);
-	pr_debug("%s: using hash %s key %u\n", __func__,
-		 host_hash > 0 ?
-		 nvme_auth_hmac_name(host_hash) : "none",
+	pr_debug("%s: using dhchap hash %s key %08x\n", __func__,
+		 nvme_auth_hmac_name(ctrl->shash_id),
 		 key_serial(ctrl->host_key));
-	if (ctrl->ctrl_key) {
-		ctrl_hash = nvme_dhchap_psk_hash(ctrl->ctrl_key);
-		pr_debug("%s: using ctrl hash %s key %u\n", __func__,
-			 ctrl_hash > 0 ?
-			 nvme_auth_hmac_name(ctrl_hash) : "none",
+	if (ctrl->ctrl_key)
+		pr_debug("%s: using dhchap ctrl hash %s key %08x\n", __func__,
+			 nvme_auth_hmac_name(ctrl->shash_id),
 			 key_serial(ctrl->ctrl_key));
-	}
 #endif
 out_unlock:
 	up_read(&nvmet_config_sem);
@@ -266,12 +273,14 @@ void nvmet_destroy_auth(struct nvmet_ctrl *ctrl)
 	ctrl->dh_key = NULL;
 
 	if (ctrl->host_key) {
-		key_invalidate(ctrl->host_key);
+		pr_debug("%s: drop host key %08x\n",
+			 __func__, key_serial(ctrl->host_key));
 		key_put(ctrl->host_key);
 		ctrl->host_key = NULL;
 	}
 	if (ctrl->ctrl_key) {
-		key_invalidate(ctrl->ctrl_key);
+		pr_debug("%s: drop ctrl key %08x\n",
+			 __func__, key_serial(ctrl->ctrl_key));
 		key_put(ctrl->ctrl_key);
 		ctrl->ctrl_key = NULL;
 	}
diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index ff3a8d74de59966952a3991542077feebae10770..01a7e3bc87881e87df57f9d9c3135ca25bf53520 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -15,6 +15,7 @@
 #include <linux/pci-p2pdma.h>
 #ifdef CONFIG_NVME_TARGET_AUTH
 #include <linux/nvme-auth.h>
+#include <linux/key-type.h>
 #endif
 #include <linux/nvme-keyring.h>
 #include <crypto/kpp.h>
@@ -2234,15 +2235,28 @@ static struct config_group nvmet_ports_group;
 static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
 		char *page)
 {
-	char *dhchap_secret;
+	struct nvmet_host *host = to_host(item);
+	struct key *key;
 	ssize_t ret;
 
 	down_read(&nvmet_config_sem);
-	dhchap_secret = to_host(item)->dhchap_secret;
-	if (!dhchap_secret)
-		ret = sprintf(page, "\n");
-	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+	if (!host->dhchap_key) {
+		ret = snprintf(page, PAGE_SIZE, "\n");
+		goto out;
+	}
+	key = key_get(host->dhchap_key);
+	down_read(&key->sem);
+	ret = nvme_dhchap_validate_key(key);
+	if (!ret) {
+		ret = key->type->read(key, page, PAGE_SIZE);
+		if (ret > 0) {
+			page[ret] = '\n';
+			ret++;
+		}
+	}
+	up_read(&key->sem);
+	key_put(key);
+out:
 	up_read(&nvmet_config_sem);
 	return ret;
 }
@@ -2251,9 +2265,19 @@ static ssize_t nvmet_host_dhchap_key_store(struct config_item *item,
 		const char *page, size_t count)
 {
 	struct nvmet_host *host = to_host(item);
+	u8 *keydata = NULL;
+	size_t len;
 	int ret;
 
-	ret = nvmet_auth_set_key(host, page, false);
+	len = strcspn(page, "\n");
+	if (len) {
+		keydata = kstrndup(page, len, GFP_KERNEL);
+		if (!keydata)
+			return -ENOMEM;
+	}
+
+	ret = nvmet_auth_set_key(host, keydata, false);
+	kfree_sensitive(keydata);
 	/*
 	 * Re-authentication is a soft state, so keep the
 	 * current authentication valid until the host
@@ -2267,15 +2291,28 @@ CONFIGFS_ATTR(nvmet_host_, dhchap_key);
 static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
 		char *page)
 {
-	char *dhchap_secret = to_host(item)->dhchap_ctrl_secret;
+	struct nvmet_host *host = to_host(item);
+	struct key *key;
 	ssize_t ret;
 
 	down_read(&nvmet_config_sem);
-	dhchap_secret = to_host(item)->dhchap_ctrl_secret;
-	if (!dhchap_secret)
-		ret = sprintf(page, "\n");
-	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+	if (!host->dhchap_ctrl_key) {
+		ret = snprintf(page, PAGE_SIZE, "\n");
+		goto out;
+	}
+	key = key_get(host->dhchap_ctrl_key);
+	down_read(&key->sem);
+	ret = nvme_dhchap_validate_key(key);
+	if (!ret) {
+		ret = key->type->read(key, page, PAGE_SIZE);
+		if (ret > 0) {
+			page[ret] = '\n';
+			ret++;
+		}
+	}
+	up_read(&key->sem);
+	key_put(key);
+out:
 	up_read(&nvmet_config_sem);
 	return ret;
 }
@@ -2284,9 +2321,19 @@ static ssize_t nvmet_host_dhchap_ctrl_key_store(struct config_item *item,
 		const char *page, size_t count)
 {
 	struct nvmet_host *host = to_host(item);
+	u8 *keydata = NULL;
+	size_t len;
 	int ret;
 
-	ret = nvmet_auth_set_key(host, page, true);
+	len = strcspn(page, "\n");
+	if (len) {
+		keydata = kstrndup(page, len, GFP_KERNEL);
+		if (!keydata)
+			return -ENOMEM;
+	}
+
+	ret = nvmet_auth_set_key(host, keydata, true);
+	kfree_sensitive(keydata);
 	/*
 	 * Re-authentication is a soft state, so keep the
 	 * current authentication valid until the host
@@ -2365,8 +2412,7 @@ static void nvmet_host_release(struct config_item *item)
 	struct nvmet_host *host = to_host(item);
 
 #ifdef CONFIG_NVME_TARGET_AUTH
-	kfree(host->dhchap_secret);
-	kfree(host->dhchap_ctrl_secret);
+	nvmet_auth_clear_key(host);
 #endif
 	kfree(host);
 }
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index 1dfdac159dab044566aac47862665784feddec0a..9ed125858cd574778c334f9c38f78c2819b4b9de 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -399,12 +399,8 @@ static inline struct nvmet_subsys *namespaces_to_subsys(
 
 struct nvmet_host {
 	struct config_group	group;
-	char			*dhchap_secret;
-	char			*dhchap_ctrl_secret;
-	int			dhchap_key_offset;
-	int			dhchap_ctrl_key_offset;
-	u8			dhchap_key_hash;
-	u8			dhchap_ctrl_key_hash;
+	struct key		*dhchap_key;
+	struct key		*dhchap_ctrl_key;
 	u8			dhchap_hash_id;
 	u8			dhchap_dhgroup_id;
 };
@@ -998,6 +994,7 @@ u32 nvmet_auth_send_data_len(struct nvmet_req *req);
 void nvmet_execute_auth_send(struct nvmet_req *req);
 u32 nvmet_auth_receive_data_len(struct nvmet_req *req);
 void nvmet_execute_auth_receive(struct nvmet_req *req);
+void nvmet_auth_clear_key(struct nvmet_host *host);
 int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 		       bool set_ctrl);
 int nvmet_auth_set_host_hash(struct nvmet_host *host, const char *hash);
diff --git a/include/linux/nvme-auth.h b/include/linux/nvme-auth.h
index ac618b82585ec8d81f1aa92823821488eba32a32..fa183b02424fe8fa17cc040093ba5f5282ec1ba3 100644
--- a/include/linux/nvme-auth.h
+++ b/include/linux/nvme-auth.h
@@ -31,7 +31,6 @@ void nvme_auth_hmac_update(struct nvme_auth_hmac_ctx *hmac, const u8 *data,
 			   size_t data_len);
 void nvme_auth_hmac_final(struct nvme_auth_hmac_ctx *hmac, u8 *out);
 
-struct key *nvme_auth_extract_key(const char *secret, size_t secret_len);
 int nvme_auth_transform_key(struct key *key, const char *nqn,
 			    u8 **transformed_secret);
 int nvme_auth_augmented_challenge(u8 hmac_id, const u8 *skey, size_t skey_len,

-- 
2.51.0

