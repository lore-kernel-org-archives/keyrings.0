Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732526;
	b=gXZUFSLiLcOhbXHler6MQ+TIYlUhnW38qSCGc8yWL25kssVMVgknqkIyJRX0hWkh0Ik9
	 ojHIqSe/ZmM+duc4coAKUfzvVZXf+fY1bQ1bgXgadTu4U3mgILgJ+obBiZMcC+G3jI2+g
	 qH4ADW0pPUtHP9Gn82CEdAIUaZ4corSWY0gJR5oNf1tmvPABFg4nKvuUZR6WAyL9EG/CQ
	 s2eSE9SFiZXyeAnEJzV1CAeWnUYtjZ4o0W1FdrdC0ZdZGi/5lf8v/V3fLFgadEslVFJhy
	 cKtWMGUNB0YpKak9E0huE5mhuI7lRCgtgm/n5hy3NEC4f5Le0EHLFHye43v7Gox7Xrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732526;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/vTWYAMUpo3JWpZ9ahe8rRHo6GrAWV+No0Bmf4Rzsq8=;
	b=yaegKTs6GXlbN9RD12z1tuHAmXRz0lOnopHRvcHPvWouXQBaLG1Jle5eABLyVQkJCGZE
	 a+cAR6s7s4PilBHi53NjLbGeDnPrAz96CL8ZNOsvUTiD2OsjBiYB5ecxwvdEk28zOAHvC
	 Km6A0ba3NFc4bNvKfn6h5tAYfBAR7x6YXYiUWH6fap/8ieXzvxFHwYz5wOUKSsIrPe++I
	 kzmvMi3p8iHH/3HMrRp/wVKwc3GBtitQJJGECKuLTVnG6U6fI2IYnv8Fego2Wk2LgpyOs
	 v488S9IjhTn3VgPVd7VN5+Wk0R75wOYgd8SrwxmoH5guVCS8FfK1Zrz/n6B9/zAmMPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZBWReG8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AEEC606A32D;
	Tue,  8 Dec 2026 12:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZBWReG8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 408B31F00A12;
	Tue,  8 Dec 2026 12:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732526;
	bh=/vTWYAMUpo3JWpZ9ahe8rRHo6GrAWV+No0Bmf4Rzsq8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dZBWReG83zc3UZnqwLoLioR2+isvE8Kr75veXyIzDPyxp4p3rGsrF9v8g0AspBwgm
	 F2jK5ayWhGEEYcwrTfy4cTUgDg5P/hVrnbTblD31qnMwXzZQB1nNJ8dpFPO15ZL5/O
	 NT5+QAKLvEtv+DTNBkz2bUsvPZgHb6Eo2b2FRs9VbCCfBXFOLZY14EHxZaUT4HEQ2K
	 ASCoaS0iJ/ZHHcF/Q1NWuGysV6fgz6IJH0hnM3js+ivG2yFYXzFWoEvZUTShHnX1Bu
	 1odXGuDNsDaKk7uej+/698nCQMPnPDUHBSfkQE2LcXCuZPcYNXu5jb0b9Y+qxT8Oor
	 +DeKOmeUQQknQ==
From: Hannes Reinecke <hare@kernel.org>
Date: Tue, 08 Dec 2026 13:21:12 +0100
Subject: [PATCH v8 10/15] nvme: allow to pass in key description as dhchap
 secret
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
Message-Id: <20261208-dhchap-keyring-v4-v8-10-78b559207d47@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=18008;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=kHbKWG9HrBwQatHiY6sHGm/D+zuMlrMErQI9m15mbM4=;
 b=S+TWXL3BzYi5/47nix59ZSOtI7k2bz529hcNyntlhGOv1ejuMElfM8SkC4dMmNzJAt/ADyz3P
 JomGFz1pkkHDCOBAN5i6nXD5qoF1rJTwJkOMOyQ/zstVpbFNqsj9rr7
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

In order to use pre-populated keys update 'nvme_auth_extract_key()'
to accept a key description argument in addition to the currently
implemented raw key data. To mark this change rename the 'secret'
parameter of that function to 'input', and add a function description
to document the usage. Also add a 'generated' flag to distinguish
whether the keys have been auto-generated (which should be revoked
after use) or pre-populated (which should not be revoked).

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/common/auth.c     | 23 ++++++++++++++++++-----
 drivers/nvme/host/auth.c       | 16 ++++++++++++++++
 drivers/nvme/host/fabrics.c    | 30 ++++++++++++++++++++++++++++--
 drivers/nvme/host/fabrics.h    |  4 ++++
 drivers/nvme/host/nvme.h       |  2 ++
 drivers/nvme/host/sysfs.c      | 33 ++++++++++++++++++++++++---------
 drivers/nvme/target/auth.c     | 32 +++++++++++++++++++++-----------
 drivers/nvme/target/configfs.c | 12 ++++++++----
 drivers/nvme/target/nvmet.h    |  2 ++
 include/linux/nvme-auth.h      |  3 ++-
 10 files changed, 125 insertions(+), 32 deletions(-)

diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
index ce16e7bf0c0edb892386dda97aacca0e758d3324..15e72fe8868af5698809cd6634a1f1f1da11ca2d 100644
--- a/drivers/nvme/common/auth.c
+++ b/drivers/nvme/common/auth.c
@@ -143,19 +143,32 @@ EXPORT_SYMBOL_GPL(nvme_auth_hmac_hash_len);
 /**
  * nvme_auth_extract_key - extract the DH-HMAC-CHAP key
  *
- * @secret: key data
- * @secret_len: length of @secret
+ * @input: key description or key data
+ * @input_len: length of @input
+ * @generated: indicate whether a key has been generated
  *
- * Extracts a dhchap key from @secret.
+ * Extracts or generates a key from @input.
+ * @input can either be a key description or raw key data; in
+ * the latter case a key is generated from @input and
+ * @generated is set to 'true'.
  *
  * Returns the dhchap key or an error pointer on failure.
  */
-struct key *nvme_auth_extract_key(const char *secret, size_t secret_len)
+struct key *nvme_auth_extract_key(const char *input, size_t input_len,
+				  bool *generated)
 {
 	struct key *key;
 
-	key = nvme_dhchap_psk_create(secret, secret_len);
+	/* Check if @input is a key description */
+	key = nvme_dhchap_psk_lookup(input);
 	if (!IS_ERR(key)) {
+		*generated = false;
+		return key;
+	}
+	/* Generate a key from @input data */
+	key = nvme_dhchap_psk_create(input, input_len);
+	if (!IS_ERR(key)) {
+		*generated = true;
 		pr_debug("generated dhchap key %s\n",
 			 key->description);
 	}
diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
index 02eaf947b14925cd3bc806b6d22ab6cd0e0251eb..b10081823f54f38aa582ab0275ca0abaf526c04c 100644
--- a/drivers/nvme/host/auth.c
+++ b/drivers/nvme/host/auth.c
@@ -1027,15 +1027,26 @@ static void nvme_ctrl_auth_work(struct work_struct *work)
 static void nvme_auth_clear_key(struct nvme_ctrl *ctrl, bool is_ctrl)
 {
 	struct key *key;
+	bool generated;
 
 	if (is_ctrl) {
 		key = ctrl->ctrl_key;
 		ctrl->ctrl_key = NULL;
+		generated = ctrl->ctrl_key_generated;
+		ctrl->ctrl_key_generated = false;
 	} else {
 		key = ctrl->host_key;
 		ctrl->host_key = NULL;
+		generated = ctrl->host_key_generated;
+		ctrl->host_key_generated = false;
 	}
 	if (key) {
+		if (generated) {
+			dev_dbg(ctrl->device, "%s: revoke dhchap%s key %08x\n",
+				__func__, is_ctrl ? " ctrl" : " host",
+				key_serial(key));
+			key_revoke(key);
+		}
 		dev_dbg(ctrl->device, "%s: drop dhchap%s key %08x\n",
 			__func__, is_ctrl ? " ctrl" : " host",
 			key_serial(key));
@@ -1050,6 +1061,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 {
 	struct nvme_dhchap_queue_context *chap;
 	struct key *host_key, *ctrl_key = NULL;
+	bool host_key_generated, ctrl_key_generated;
 	int i, ret;
 
 	mutex_init(&ctrl->dhchap_auth_mutex);
@@ -1075,6 +1087,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 		key_put(host_key);
 		return ret;
 	}
+	host_key_generated = ctrl->opts->dhchap_key_generated;
 
 	if (ctrl->opts->dhchap_ctrl_key) {
 		ctrl_key = key_lookup(ctrl->opts->dhchap_ctrl_key);
@@ -1092,6 +1105,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 			key_put(host_key);
 			return -EKEYREVOKED;
 		}
+		ctrl_key_generated = ctrl->opts->dhchap_ctrl_key_generated;
 	}
 
 	pr_debug("%s: using dhchap host key %08x\n",
@@ -1099,6 +1113,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 	if (ctrl->host_key)
 		nvme_auth_clear_host_key(ctrl);
 	ctrl->host_key = host_key;
+	ctrl->host_key_generated = host_key_generated;
 
 	if (ctrl->ctrl_key)
 		nvme_auth_clear_ctrl_key(ctrl);
@@ -1106,6 +1121,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 		pr_debug("%s: using dhchap ctrl key %08x\n",
 			 __func__, key_serial(ctrl_key));
 		ctrl->ctrl_key = ctrl_key;
+		ctrl->ctrl_key_generated = ctrl_key_generated;
 	}
 
 	ctrl->dhchap_ctxs = kvzalloc_objs(*chap, ctrl_max_dhchaps(ctrl));
diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index fdf0473ed2560d6736798d8f7f72f0404f8c1bb8..0dd7e5fd0711eb7dda02c99d1420975d1f48f858 100644
--- a/drivers/nvme/host/fabrics.c
+++ b/drivers/nvme/host/fabrics.c
@@ -750,7 +750,9 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 	opts->keyring = NULL;
 	opts->concat = false;
 	opts->dhchap_key = 0;
+	opts->dhchap_key_generated = false;
 	opts->dhchap_ctrl_key = 0;
+	opts->dhchap_ctrl_key_generated = false;
 
 	options = o = kstrdup(buf, GFP_KERNEL);
 	if (!options)
@@ -1098,7 +1100,8 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 	if (host_secret) {
 #ifdef CONFIG_NVME_HOST_AUTH
 		pr_debug("lookup dhchap host secret '%s'\n", host_secret);
-		key = nvme_auth_extract_key(host_secret, strlen(host_secret));
+		key = nvme_auth_extract_key(host_secret, strlen(host_secret),
+					    &opts->dhchap_key_generated);
 		if (IS_ERR(key)) {
 			ret = PTR_ERR(key);
 			goto out;
@@ -1115,7 +1118,8 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 			goto out;
 		}
 		pr_debug("lookup dhchap ctrl secret '%s'\n", ctrl_secret);
-		key = nvme_auth_extract_key(ctrl_secret, strlen(ctrl_secret));
+		key = nvme_auth_extract_key(ctrl_secret, strlen(ctrl_secret),
+					    &opts->dhchap_ctrl_key_generated);
 		if (IS_ERR(key)) {
 			ret = PTR_ERR(key);
 			goto out;
@@ -1330,7 +1334,29 @@ static int nvmf_check_allowed_opts(struct nvmf_ctrl_options *opts,
 
 void nvmf_free_options(struct nvmf_ctrl_options *opts)
 {
+	struct key *key;
+
 	nvmf_host_put(opts->host);
+	if (opts->dhchap_key &&
+	    opts->dhchap_key_generated) {
+		key = key_lookup(opts->dhchap_key);
+		if (!IS_ERR(key)) {
+			pr_debug("revoke dhchap host key %08x\n",
+				 opts->dhchap_key);
+			key_revoke(key);
+			key_put(key);
+		}
+	}
+	if (opts->dhchap_ctrl_key &&
+	    opts->dhchap_ctrl_key_generated) {
+		key = key_lookup(opts->dhchap_ctrl_key);
+		if (!IS_ERR(key)) {
+			pr_debug("revoke dhchap ctrl key %08x\n",
+				 opts->dhchap_ctrl_key);
+			key_revoke(key);
+			key_put(key);
+		}
+	}
 	key_put(opts->keyring);
 	key_put(opts->tls_key);
 	kfree(opts->transport);
diff --git a/drivers/nvme/host/fabrics.h b/drivers/nvme/host/fabrics.h
index 49a6f6b6833a852a55e3bd3a3fbf3f1ca3e8c5d0..f2cce812362e2e9ec2f35837f16fbdf11ee87c35 100644
--- a/drivers/nvme/host/fabrics.h
+++ b/drivers/nvme/host/fabrics.h
@@ -99,6 +99,8 @@ enum {
  * @dhchap_key: DH-HMAC-CHAP pre-shared key
  * @dhchap_ctrl_key: DH-HMAC-CHAP controller pre-shared key for bi-directional
  *              authentication
+ * @dhchap_key_generated: True if the @dhchap_key has been auto-generated
+ * @dhchap_ctrl_key_generated: True if @dhchap_ctrl_key has been auto-generated
  * @keyring:    Keyring to use for key lookups
  * @tls_key:    TLS key for encrypted connections (TCP)
  * @tls:        Start TLS encrypted connections (TCP)
@@ -129,6 +131,8 @@ struct nvmf_ctrl_options {
 	struct nvmf_host	*host;
 	key_serial_t		dhchap_key;
 	key_serial_t		dhchap_ctrl_key;
+	bool			dhchap_key_generated;
+	bool			dhchap_ctrl_key_generated;
 	struct key		*keyring;
 	struct key		*tls_key;
 	bool			tls;
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 434e3612c996a969075aa5844c51906c605e6f56..1161f94cca19b1e223ebc4e2894c6e3ae7d6779a 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -464,6 +464,8 @@ struct nvme_ctrl {
 	struct key *host_key;
 	struct key *ctrl_key;
 	u16 transaction;
+	bool host_key_generated;
+	bool ctrl_key_generated;
 #endif
 	key_serial_t tls_pskid;
 
diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 1dcf1bcb5d4c8245d8d200506ed80ac7099cb545..768e167cb283c52e9b5f492c133972ce59edcf48 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -833,13 +833,14 @@ static ssize_t dhchap_secret_show(struct device *dev,
 	down_read(&key->sem);
 	if (key_validate(key))
 		count = sysfs_emit(buf, "<invalidated>\n");
-	else {
+	else if (ctrl->host_key_generated) {
 		count = key->type->read(key, buf, PAGE_SIZE);
 		if (count > 0) {
 			buf[count] = '\n';
 			count++;
 		}
-	}
+	} else
+		count = sysfs_emit(buf, "%s\n", key->description);
 	up_read(&key->sem);
 	mutex_unlock(&ctrl->dhchap_auth_mutex);
 	return count;
@@ -851,6 +852,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
 	struct key *key, *old_key;
 	char *dhchap_secret;
+	bool generated = false;
 	size_t len;
 
 	if (!ctrl->host_key || !count)
@@ -863,7 +865,8 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	memcpy(dhchap_secret, buf, len);
 	nvme_auth_stop(ctrl);
 
-	key = nvme_auth_extract_key(dhchap_secret, len);
+	key = nvme_auth_extract_key(dhchap_secret, len,
+				    &generated);
 	if (IS_ERR(key)) {
 		kfree_sensitive(dhchap_secret);
 		return PTR_ERR(key);
@@ -873,10 +876,15 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	if (old_key && key_serial(old_key) == key_serial(key)) {
 		dev_warn(ctrl->device, "using existing key %08x\n",
 			 key_serial(old_key));
-		key_revoke(key);
 		old_key = key;
 	} else {
+		if (ctrl->host_key_generated) {
+			dev_dbg(ctrl->device, "revoke host key %08x\n",
+				key_serial(old_key));
+			key_revoke(old_key);
+		}
 		ctrl->host_key = key;
+		ctrl->host_key_generated = generated;
 	}
 	mutex_unlock(&ctrl->dhchap_auth_mutex);
 	key_put(old_key);
@@ -903,16 +911,18 @@ static ssize_t dhchap_ctrl_secret_show(struct device *dev,
 		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		return sysfs_emit(buf, "none\n");
 	}
+
 	down_read(&key->sem);
 	if (key_validate(key))
 		count = sysfs_emit(buf, "<invalidated>\n");
-	else {
+	else if (ctrl->ctrl_key_generated) {
 		count = key->type->read(key, buf, PAGE_SIZE);
 		if (count > 0) {
 			buf[count] = '\n';
 			count++;
 		}
-	}
+	} else
+		count = sysfs_emit(buf, "%s\n", key->description);
 	up_read(&key->sem);
 	mutex_unlock(&ctrl->dhchap_auth_mutex);
 	return count;
@@ -924,6 +934,7 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
 	struct key *key, *old_key;
 	char *dhchap_secret;
+	bool generated = false;
 	size_t len;
 
 	if (!ctrl->ctrl_key || !count)
@@ -935,7 +946,8 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 		return -ENOMEM;
 	memcpy(dhchap_secret, buf, len);
 	nvme_auth_stop(ctrl);
-	key = nvme_auth_extract_key(dhchap_secret, len);
+	key = nvme_auth_extract_key(dhchap_secret, len,
+				    &generated);
 	if (IS_ERR(key)) {
 		kfree_sensitive(dhchap_secret);
 		return PTR_ERR(key);
@@ -947,10 +959,13 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 			 key_serial(old_key));
 		old_key = key;
 	} else {
-		dev_dbg(ctrl->device, "revoke ctrl key %08x\n",
+		if (ctrl->ctrl_key_generated) {
+			dev_dbg(ctrl->device, "revoke ctrl key %08x\n",
 				key_serial(old_key));
-		key_revoke(old_key);
+			key_revoke(old_key);
+		}
 		ctrl->ctrl_key = key;
+		ctrl->ctrl_key_generated = generated;
 	}
 	mutex_unlock(&ctrl->dhchap_auth_mutex);
 	key_put(old_key);
diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index bc645cccdd5cd87f111fd88a4b7f3ca8af8742af..3ee2b887d4dd3b6bf55deda9d1c2bbc6c8bc9577 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -20,31 +20,38 @@
 #include "nvmet.h"
 
 static int nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
-				 struct key *new_key)
+				 struct key *new_key, bool new_generated)
 {
 	key_serial_t old_key_id = 0, new_key_id = key_serial(new_key);
 	struct key *key = NULL;
+	bool generated = false;
 
 	if (set_ctrl) {
 		if (host->dhchap_ctrl_key) {
 			if (host->dhchap_ctrl_key == new_key_id) {
-				if (new_key)
+				if (new_key && new_generated)
 					key_revoke(new_key);
 				return 0;
 			}
 			old_key_id = host->dhchap_ctrl_key;
+			generated = host->dhchap_ctrl_key_generated;
+			host->dhchap_ctrl_key_generated = false;
 		}
 		host->dhchap_ctrl_key = new_key_id;
+		host->dhchap_ctrl_key_generated = new_generated;
 	} else {
 		if (host->dhchap_key) {
 			if (host->dhchap_key == new_key_id) {
-				if (new_key)
+				if (new_key && new_generated)
 					key_revoke(new_key);
 				return 0;
 			}
 			old_key_id = host->dhchap_key;
+			generated = host->dhchap_key_generated;
+			host->dhchap_key_generated = false;
 		}
 		host->dhchap_key = new_key_id;
+		host->dhchap_key_generated = new_generated;
 	}
 	if (!old_key_id)
 		return 0;
@@ -55,40 +62,43 @@ static int nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
 			set_ctrl ? "ctrl" : "host", key_serial(key));
 		return PTR_ERR(key);
 	}
-	pr_debug("%s: revoke %s key %08x\n", __func__,
-		 set_ctrl ? "ctrl" : "host", key_serial(key));
-	key_revoke(key);
+	if (generated) {
+		pr_debug("%s: revoke %s key %08x\n", __func__,
+			 set_ctrl ? "ctrl" : "host", key_serial(key));
+		key_revoke(key);
+	}
 	key_put(key);
 	return 0;
 }
 
 void nvmet_auth_clear_key(struct nvmet_host *host)
 {
-	nvmet_auth_update_key(host, false, NULL);
-	nvmet_auth_update_key(host, true, NULL);
+	nvmet_auth_update_key(host, false, NULL, false);
+	nvmet_auth_update_key(host, true, NULL, false);
 }
 
 int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 		       bool set_ctrl)
 {
+	bool generated = false;
 	struct key *key;
 	size_t len;
 	int ret;
 
 	if (!secret || !strlen(secret)) {
 		down_write(&nvmet_config_sem);
-		ret = nvmet_auth_update_key(host, set_ctrl, NULL);
+		ret = nvmet_auth_update_key(host, set_ctrl, NULL, false);
 		up_write(&nvmet_config_sem);
 		return ret;
 	}
 	len = strcspn(secret, "\n");
-	key = nvme_auth_extract_key(secret, len);
+	key = nvme_auth_extract_key(secret, len, &generated);
 	if (IS_ERR(key)) {
 		pr_debug("%s: invalid key specification\n", __func__);
 		return PTR_ERR(key);
 	}
 	down_write(&nvmet_config_sem);
-	ret = nvmet_auth_update_key(host, set_ctrl, key);
+	ret = nvmet_auth_update_key(host, set_ctrl, key, generated);
 	up_write(&nvmet_config_sem);
 	key_put(key);
 	return ret;
diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index c615c9a14b6c1373a077a43503855191be02ca67..1e14a2a31d8a74222cca14f416fa08adc34017a0 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -2247,13 +2247,15 @@ static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
 	} else {
 		if (nvme_dhchap_validate_key(key))
 			ret = sprintf(page, "<invalid>\n");
-		else {
+		else if (host->dhchap_key_generated) {
 			ret = key->type->read(key, page, PAGE_SIZE);
 			if (ret > 0) {
 				page[ret] = '\n';
 				ret++;
 			}
-		}
+		} else
+			ret = scnprintf(page, PAGE_SIZE,
+					"%s\n", key->description);
 		up_read(&key->sem);
 		key_put(key);
 	}
@@ -2303,13 +2305,15 @@ static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
 	} else {
 		if (nvme_dhchap_validate_key(key))
 			ret = sprintf(page, "<invalid>\n");
-		else {
+		else if (host->dhchap_ctrl_key_generated) {
 			ret = key->type->read(key, page, PAGE_SIZE);
 			if (ret > 0) {
 				page[ret] = '\n';
 				ret++;
 			}
-		}
+		} else
+			ret = scnprintf(page, PAGE_SIZE,
+					"%s\n", key->description);
 		up_read(&key->sem);
 		key_put(key);
 	}
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index df84776b90f3e198f19f158e82ddddc473ee7296..f6848a2f4e4c7857dcd710522db80a24a13f3e3e 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -400,7 +400,9 @@ static inline struct nvmet_subsys *namespaces_to_subsys(
 struct nvmet_host {
 	struct config_group	group;
 	key_serial_t		dhchap_key;
+	bool			dhchap_key_generated;
 	key_serial_t		dhchap_ctrl_key;
+	bool			dhchap_ctrl_key_generated;
 	u8			dhchap_hash_id;
 	u8			dhchap_dhgroup_id;
 };
diff --git a/include/linux/nvme-auth.h b/include/linux/nvme-auth.h
index ac618b82585ec8d81f1aa92823821488eba32a32..1f912a40aca3fab85498f85ba43059a427bb956f 100644
--- a/include/linux/nvme-auth.h
+++ b/include/linux/nvme-auth.h
@@ -31,7 +31,8 @@ void nvme_auth_hmac_update(struct nvme_auth_hmac_ctx *hmac, const u8 *data,
 			   size_t data_len);
 void nvme_auth_hmac_final(struct nvme_auth_hmac_ctx *hmac, u8 *out);
 
-struct key *nvme_auth_extract_key(const char *secret, size_t secret_len);
+struct key *nvme_auth_extract_key(const char *input, size_t input_len,
+				  bool *generated);
 int nvme_auth_transform_key(struct key *key, const char *nqn,
 			    u8 **transformed_secret);
 int nvme_auth_augmented_challenge(u8 hmac_id, const u8 *skey, size_t skey_len,

-- 
2.51.0

