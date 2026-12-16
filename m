Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438945;
	b=2FCkAzcXsNm6yZvw2ETR0720Zpn1vxGTD5qRotxuVhrqCo38casYk6YSUpJrsl+36hPX
	 li/OdWrZJ2tYnNk4C5EsOhV/RbYxnkzQH2Wj4lhbs1JBxE2s1KHAPK2q1EOMpCPXHqNTg
	 zfiQPbD9CCC52Qkq5fj70NdDjpSPi2YEwJ1xzUwsO9DBH2Nw4vCXutF87KM4NKa80a+gF
	 ySDvUF/v00w25Kjspzkl+7qHRuJhz2XipdNPwqJKlu492qKkjoFqKmixnG+dG826FsoqL
	 DQg2Wnn4Si4aKkBY2VAHv6B4QDUiDpy0JBfvA0Th3TvqtCk1n4lUkIWVc3lKGuqMVjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438945;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VvZgWS4qlbXTB6nKRU6t93I/tbHUmkohKVUDbhjgI2s=;
	b=t0NE6I4uzi5JC72QMEUYKHJF9VEXCevGMGIQxjEbV1+bqO+BkFWudb+gi12hVCbyc5t5
	 iw6upOLEoc0aiE3ulz3Wohhw6WJVCsFspcVonLkDM3pKaCp1rMG2Ey7viffv0QOXldgqZ
	 ZPaybhZsisW3mhpaW5p8/mhldhaBMEm4AzZjYqFU4mBGF0fT9IDjAxIdpevYYKY4KSZdb
	 iz6FHl18gUS6ejC6r9RlpafPwjqL/PoDdNZKkcVR0aK4HMzfBFtFK92Cw2GY7Jbg8oLRz
	 DcHig11+p26BKRze2FKQHnLx5tjPjiLOLRoZbM+znjqJtcgBCU29e+cADXU9kwFnPeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gu6gtchJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A17606A327;
	Wed, 16 Dec 2026 16:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gu6gtchJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D59B61F01562;
	Wed, 16 Dec 2026 16:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438944;
	bh=VvZgWS4qlbXTB6nKRU6t93I/tbHUmkohKVUDbhjgI2s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Gu6gtchJEtVYMUlWXdH5jrlf3b292lwGxDEya1ClxSuomTPKuTN01/uLifu82S+f2
	 IAGxWZ+zBgW+B+VzGApiipAXULLLMY0BhTXc5wlVkGYhXyX3ETaEXPV1f2hRadbM7H
	 VuJN92ArROE941RMFjlKSR2C5DwCYtCi5uMl7k14LasjbO0+VbzFFNrYme2u5t/2Dd
	 /5Lt8DUKkKcRZ7eFROlN8C86i3BjLWLh7SzYbgQmOyuTdq0Ua8cpAdhLeRNc2E1uPf
	 jQpZfp/RuZUiaPYANUpC6ke4q101AQ94mXsyuDFvrUXOknoXqmGtShJFDmV+B++fPE
	 adRMZgJ8j5MPg==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 17:35:04 +0100
Subject: [PATCH v10 09/11] nvme: parse dhchap keys during option parsing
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
Message-Id: <20261216-dhchap-keyring-v4-v10-9-2aa8028e00fa@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797438901; l=22269;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=chYPuYYrt/7g21bLQYwi44/ObH1Zn59QTg5MnBdaYWA=;
 b=DNyJw2M/fWAaAXcpaizusacBpatMEIA9BN+zFP765SW+KdTnjycamLw3cTMCAkOetJoevxEbw
 XuN6OlJkcjQDGBgtgXKg1ZCV0dLUoiwgwb8K8GdJeLTIwdSiv/HPUaP
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

We really should parse the dhchap keys during option parsing to avoid
having to pass around the plain dhchap secret. During options parsing
we will create a 'dhchap' key with a random UUID as description, and
store a reference to the key in the 'opts' structure.
This simplifies key handling as we don't need to pass around the
secret itself, but rather validate the key before accessing the
key data.
This patch also creates two new sysfs attributes 'kxchap_host_key' and
'kxchap_ctrl_key' (to reflect the name change with NVMe Base spec 2.4),
which will display the key serial of the respective keys.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 Documentation/ABI/stable/sysfs-nvme  |  19 ++++
 drivers/nvme/common/keytype-dhchap.c |  11 +-
 drivers/nvme/host/auth.c             | 114 +++++++++++--------
 drivers/nvme/host/fabrics.c          |  75 ++++++++-----
 drivers/nvme/host/fabrics.h          |   8 +-
 drivers/nvme/host/sysfs.c            | 212 +++++++++++++++++++++++++----------
 6 files changed, 299 insertions(+), 140 deletions(-)

diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
index 1826df9161d24db41287811df30c65ee6ed550ce..2602a4e32f9b997b23c4a629d745c4136b2c8239 100644
--- a/Documentation/ABI/stable/sysfs-nvme
+++ b/Documentation/ABI/stable/sysfs-nvme
@@ -183,6 +183,25 @@ Description:
 		Only available when CONFIG_NVME_HOST_AUTH is enabled and
 		for fabrics controllers.
 
+What:		/sys/class/nvme/nvmeX/kxchap_host_key
+What:		/sys/class/nvme/nvmeX/kxchap_ctrl_key
+Date:		December 2026
+KernelVersion:	7.4
+Contact:	Hannes Reinecke <hare@suse.de>
+Description:
+		kxchap_host_key: Shows the key serial (in hexadecimal format)
+		of the key containing the DH-HMAC-CHAP secret for this controller.
+		Reading returns an empty string if not set or an error code
+		if the key is invalid.
+
+		kxchap_ctrl_key: Shows the key serial (in hexadecimal format)
+		of the key containing
+		the DH-HMAC-CHAP controller secret for bidirectional authentication.
+		Same format as dhchap_key.
+
+		Only available when CONFIG_NVME_HOST_AUTH is enabled and
+		for fabrics controllers.
+
 What:		/sys/class/nvme/nvmeX/tls_key
 Date:		August 2023
 KernelVersion:	6.7
diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/keytype-dhchap.c
index 18a257c7cdd9193faf270ee4ebb836699ced52db..2643f8eedfdc079e3b4e4d6997161f452863b191 100644
--- a/drivers/nvme/common/keytype-dhchap.c
+++ b/drivers/nvme/common/keytype-dhchap.c
@@ -261,20 +261,27 @@ static struct key_type nvme_dhchap_psk_key_type = {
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
 int nvme_dhchap_validate_key(struct key *key)
 {
 	int ret;
 
 	if (!key)
 		return -ENOKEY;
-	down_read(&key->sem);
 	if (key_is_negative(key))
 		ret = -EKEYREVOKED;
 	else
 		ret = key_validate(key);
 	if (!ret && key->type != &nvme_dhchap_psk_key_type)
 		ret = -EKEYREJECTED;
-	up_read(&key->sem);
 	return ret;
 }
 EXPORT_SYMBOL_GPL(nvme_dhchap_validate_key);
diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
index 191ac33e57979c790b8597729a06c85cccc2a97d..ba1408d951a13a38d5262009de7864c2d36c426e 100644
--- a/drivers/nvme/host/auth.c
+++ b/drivers/nvme/host/auth.c
@@ -940,11 +940,6 @@ int nvme_auth_negotiate(struct nvme_ctrl *ctrl, int qid)
 		return -ENOKEY;
 	}
 
-	if (ctrl->opts->dhchap_ctrl_secret && !ctrl->ctrl_key) {
-		dev_warn(ctrl->device, "qid %d: invalid ctrl key\n", qid);
-		return -ENOKEY;
-	}
-
 	chap = &ctrl->dhchap_ctxs[qid];
 	cancel_work_sync(&chap->auth_work);
 	queue_work(nvme_auth_wq, &chap->auth_work);
@@ -1029,42 +1024,88 @@ static void nvme_ctrl_auth_work(struct work_struct *work)
 	}
 }
 
+static void nvme_auth_clear_key(struct nvme_ctrl *ctrl, bool is_ctrl)
+{
+	struct key *key;
+
+	if (is_ctrl) {
+		key = ctrl->ctrl_key;
+		ctrl->ctrl_key = NULL;
+	} else {
+		key = ctrl->host_key;
+		ctrl->host_key = NULL;
+	}
+	if (key) {
+		dev_dbg(ctrl->device, "%s: drop dhchap%s key %08x\n",
+			__func__, is_ctrl ? " ctrl" : " host",
+			key_serial(key));
+		key_put(key);
+	}
+}
+
+#define nvme_auth_clear_host_key(c) nvme_auth_clear_key(c, false)
+#define nvme_auth_clear_ctrl_key(c) nvme_auth_clear_key(c, true)
+
 int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 {
 	struct nvme_dhchap_queue_context *chap;
-	const char *secret;
-	size_t secret_len;
+	struct key *host_key, *ctrl_key = NULL;
 	int i, ret;
 
 	mutex_init(&ctrl->dhchap_auth_mutex);
 	INIT_WORK(&ctrl->dhchap_auth_work, nvme_ctrl_auth_work);
 	if (!ctrl->opts)
 		return 0;
-	secret = ctrl->opts->dhchap_secret;
-	secret_len = secret ? strlen(secret) : 0;
-	ctrl->host_key = nvme_auth_extract_key(secret, secret_len);
-	if (IS_ERR(ctrl->host_key)) {
-		ret = PTR_ERR(ctrl->host_key);
-		ctrl->host_key = NULL;
+	if (!ctrl->opts->dhchap_key) {
+		nvme_auth_clear_host_key(ctrl);
+		nvme_auth_clear_ctrl_key(ctrl);
+		return 0;
+	}
+
+	host_key = key_get(ctrl->opts->dhchap_key);
+	down_read(&host_key->sem);
+	ret = nvme_dhchap_validate_key(host_key);
+	up_read(&host_key->sem);
+	if (ret) {
+		key_put(host_key);
+		pr_warn("dhchap host key %08x invalid\n",
+			key_serial(ctrl->opts->dhchap_key));
 		return ret;
 	}
 
-	secret = ctrl->opts->dhchap_ctrl_secret;
-	secret_len = secret ? strlen(secret) : 0;
-	ctrl->ctrl_key = nvme_auth_extract_key(secret, secret_len);
-	if (IS_ERR(ctrl->ctrl_key)) {
-		ret = PTR_ERR(ctrl->ctrl_key);
-		ctrl->ctrl_key = NULL;
-		goto err_free_dhchap_secret;
+	if (ctrl->opts->dhchap_ctrl_key) {
+		ctrl_key = key_get(ctrl->opts->dhchap_ctrl_key);
+		down_read(&ctrl_key->sem);
+		ret = nvme_dhchap_validate_key(ctrl_key);
+		up_read(&ctrl_key->sem);
+		if (ret) {
+			key_put(ctrl_key);
+			key_put(host_key);
+			pr_warn("dhchap ctrl key %08x invalid\n",
+				key_serial(ctrl->opts->dhchap_ctrl_key));
+			return ret;
+		}
 	}
 
-	if (!ctrl->opts->dhchap_secret && !ctrl->opts->dhchap_ctrl_secret)
-		return 0;
+	pr_debug("%s: using dhchap host key %08x\n",
+	       __func__, key_serial(host_key));
+	if (ctrl->host_key)
+		nvme_auth_clear_host_key(ctrl);
+	ctrl->host_key = host_key;
+
+	if (ctrl->ctrl_key)
+		nvme_auth_clear_ctrl_key(ctrl);
+	if (ctrl_key) {
+		pr_debug("%s: using dhchap ctrl key %08x\n",
+			 __func__, key_serial(ctrl_key));
+		ctrl->ctrl_key = ctrl_key;
+	}
 
 	ctrl->dhchap_ctxs = kvzalloc_objs(*chap, ctrl_max_dhchaps(ctrl));
 	if (!ctrl->dhchap_ctxs) {
-		ret = -ENOMEM;
-		goto err_free_dhchap_ctrl_secret;
+		nvme_auth_clear_ctrl_key(ctrl);
+		nvme_auth_clear_host_key(ctrl);
+		return -ENOMEM;
 	}
 
 	for (i = 0; i < ctrl_max_dhchaps(ctrl); i++) {
@@ -1076,19 +1117,6 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 	}
 
 	return 0;
-err_free_dhchap_ctrl_secret:
-	if (ctrl->ctrl_key) {
-		key_invalidate(ctrl->ctrl_key);
-		key_put(ctrl->ctrl_key);
-		ctrl->ctrl_key = NULL;
-	}
-err_free_dhchap_secret:
-	if (ctrl->host_key) {
-		key_invalidate(ctrl->host_key);
-		key_put(ctrl->host_key);
-		ctrl->host_key = NULL;
-	}
-	return ret;
 }
 EXPORT_SYMBOL_GPL(nvme_auth_init_ctrl);
 
@@ -1107,16 +1135,8 @@ void nvme_auth_free(struct nvme_ctrl *ctrl)
 			nvme_auth_free_dhchap(&ctrl->dhchap_ctxs[i]);
 		kvfree(ctrl->dhchap_ctxs);
 	}
-	if (ctrl->host_key) {
-		key_invalidate(ctrl->host_key);
-		key_put(ctrl->host_key);
-		ctrl->host_key = NULL;
-	}
-	if (ctrl->ctrl_key) {
-		key_invalidate(ctrl->ctrl_key);
-		key_put(ctrl->ctrl_key);
-		ctrl->ctrl_key = NULL;
-	}
+	nvme_auth_clear_host_key(ctrl);
+	nvme_auth_clear_ctrl_key(ctrl);
 }
 EXPORT_SYMBOL_GPL(nvme_auth_free);
 
diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index 54c52043663d346e112c582f329dd7d221f86fe2..e14c6b828fac316dc7342a3738a961ae3aa1b725 100644
--- a/drivers/nvme/host/fabrics.c
+++ b/drivers/nvme/host/fabrics.c
@@ -12,7 +12,9 @@
 #include <linux/seq_file.h>
 #include "nvme.h"
 #include "fabrics.h"
+#include <linux/nvme-auth.h>
 #include <linux/nvme-keyring.h>
+#include <linux/key-type.h>
 
 static DECLARE_RWSEM(nvmf_transports_rwsem);
 static LIST_HEAD_GUARDED(nvmf_transports, nvmf_transports_rwsem);
@@ -752,6 +754,7 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 {
 	substring_t args[MAX_OPT_ARGS];
 	char *options, *o, *p;
+	char *host_secret = NULL, *ctrl_secret = NULL;
 	int token, ret = 0;
 	size_t nqnlen  = 0;
 	int ctrl_loss_tmo = NVMF_DEF_CTRL_LOSS_TMO, key_id;
@@ -773,6 +776,8 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 	opts->tls_key = NULL;
 	opts->keyring = NULL;
 	opts->concat = false;
+	opts->dhchap_key = NULL;
+	opts->dhchap_ctrl_key = NULL;
 
 	options = o = kstrdup(buf, GFP_KERNEL);
 	if (!options)
@@ -1055,14 +1060,8 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 				ret = -ENOMEM;
 				goto out;
 			}
-			if (strlen(p) < 11 || strncmp(p, "DHHC-1:", 7)) {
-				pr_err("Invalid DH-CHAP secret %s\n", p);
-				kfree_sensitive(p);
-				ret = -EINVAL;
-				goto out;
-			}
-			kfree_sensitive(opts->dhchap_secret);
-			opts->dhchap_secret = p;
+			kfree_sensitive(host_secret);
+			host_secret = p;
 			break;
 		case NVMF_OPT_DHCHAP_CTRL_SECRET:
 			p = match_strdup(args);
@@ -1070,14 +1069,8 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 				ret = -ENOMEM;
 				goto out;
 			}
-			if (strlen(p) < 11 || strncmp(p, "DHHC-1:", 7)) {
-				pr_err("Invalid DH-CHAP secret %s\n", p);
-				kfree_sensitive(p);
-				ret = -EINVAL;
-				goto out;
-			}
-			kfree_sensitive(opts->dhchap_ctrl_secret);
-			opts->dhchap_ctrl_secret = p;
+			kfree_sensitive(ctrl_secret);
+			ctrl_secret = p;
 			break;
 		case NVMF_OPT_TLS:
 			if (!IS_ENABLED(CONFIG_NVME_TCP_TLS)) {
@@ -1121,6 +1114,41 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 			pr_warn("failfast tmo (%d) larger than controller loss tmo (%d)\n",
 				opts->fast_io_fail_tmo, ctrl_loss_tmo);
 	}
+
+	opts->host = nvmf_host_add(hostnqn, &hostid);
+	if (IS_ERR(opts->host)) {
+		ret = PTR_ERR(opts->host);
+		opts->host = NULL;
+		goto out;
+	}
+
+	if (host_secret) {
+#ifdef CONFIG_NVME_HOST_AUTH
+		key = nvme_dhchap_psk_create(host_secret, strlen(host_secret));
+		if (IS_ERR(key)) {
+			ret = PTR_ERR(key);
+			goto out;
+		}
+		pr_debug("using dhchap host key %08x\n", key_serial(key));
+		opts->dhchap_key = key;
+#endif
+	}
+	if (ctrl_secret) {
+#ifdef CONFIG_NVME_HOST_AUTH
+		if (!opts->dhchap_key) {
+			ret = -EINVAL;
+			goto out;
+		}
+		key = nvme_dhchap_psk_create(ctrl_secret, strlen(ctrl_secret));
+		if (IS_ERR(key)) {
+			ret = PTR_ERR(key);
+			goto out;
+		}
+		pr_debug("using dhchap ctrl key %08x\n", key_serial(key));
+		opts->dhchap_ctrl_key = key;
+#endif
+	}
+
 	if (opts->concat) {
 		if (opts->tls) {
 			pr_err("Secure concatenation over TLS is not supported\n");
@@ -1132,21 +1160,16 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 			ret = -EINVAL;
 			goto out;
 		}
-		if (!opts->dhchap_secret) {
+		if (!opts->dhchap_key) {
 			pr_err("Need to enable DH-CHAP for secure concatenation\n");
 			ret = -EINVAL;
 			goto out;
 		}
 	}
 
-	opts->host = nvmf_host_add(hostnqn, &hostid);
-	if (IS_ERR(opts->host)) {
-		ret = PTR_ERR(opts->host);
-		opts->host = NULL;
-		goto out;
-	}
-
 out:
+	kfree_sensitive(ctrl_secret);
+	kfree_sensitive(host_secret);
 	kfree(options);
 	return ret;
 }
@@ -1331,6 +1354,8 @@ static int nvmf_check_allowed_opts(struct nvmf_ctrl_options *opts,
 void nvmf_free_options(struct nvmf_ctrl_options *opts)
 {
 	nvmf_host_put(opts->host);
+	key_put(opts->dhchap_key);
+	key_put(opts->dhchap_ctrl_key);
 	key_put(opts->keyring);
 	key_put(opts->tls_key);
 	kfree(opts->transport);
@@ -1339,8 +1364,6 @@ void nvmf_free_options(struct nvmf_ctrl_options *opts)
 	kfree(opts->subsysnqn);
 	kfree(opts->host_traddr);
 	kfree(opts->host_iface);
-	kfree_sensitive(opts->dhchap_secret);
-	kfree_sensitive(opts->dhchap_ctrl_secret);
 	kfree(opts);
 }
 EXPORT_SYMBOL_GPL(nvmf_free_options);
diff --git a/drivers/nvme/host/fabrics.h b/drivers/nvme/host/fabrics.h
index caf5503d0833296aa03c028c0199cf92cc409edc..786f1b4819f076ac1f133070523be1780ec4d8b7 100644
--- a/drivers/nvme/host/fabrics.h
+++ b/drivers/nvme/host/fabrics.h
@@ -96,8 +96,8 @@ enum {
  * @discovery_nqn: indicates if the subsysnqn is the well-known discovery NQN.
  * @kato:	Keep-alive timeout.
  * @host:	Virtual NVMe host, contains the NQN and Host ID.
- * @dhchap_secret: DH-HMAC-CHAP secret
- * @dhchap_ctrl_secret: DH-HMAC-CHAP controller secret for bi-directional
+ * @dhchap_key: DH-HMAC-CHAP pre-shared key
+ * @dhchap_ctrl_key: DH-HMAC-CHAP controller pre-shared key for bi-directional
  *              authentication
  * @keyring:    Keyring to use for key lookups
  * @tls_key:    TLS key for encrypted connections (TCP)
@@ -127,8 +127,8 @@ struct nvmf_ctrl_options {
 	bool			duplicate_connect;
 	unsigned int		kato;
 	struct nvmf_host	*host;
-	char			*dhchap_secret;
-	char			*dhchap_ctrl_secret;
+	struct key		*dhchap_key;
+	struct key		*dhchap_ctrl_key;
 	struct key		*keyring;
 	struct key		*tls_key;
 	bool			tls;
diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 281f8e72b21c430d9e01cc092d47a10df15818fa..d1f57f715be0adf208980b1500bab0b40e0b1ddd 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -6,6 +6,8 @@
  */
 
 #include <linux/nvme-auth.h>
+#include <linux/nvme-keyring.h>
+#include <linux/key-type.h>
 #include <linux/blkdev.h>
 
 #include "nvme.h"
@@ -818,55 +820,74 @@ static ssize_t dhchap_secret_show(struct device *dev,
 		struct device_attribute *attr, char *buf)
 {
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
-	struct nvmf_ctrl_options *opts = ctrl->opts;
+	struct key *key;
+	ssize_t count, ret;
 
-	if (!opts->dhchap_secret)
+	mutex_lock(&ctrl->dhchap_auth_mutex);
+	key = ctrl->host_key;
+	if (!key) {
+		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		return sysfs_emit(buf, "none\n");
-	return sysfs_emit(buf, "%s\n", opts->dhchap_secret);
+	}
+
+	down_read(&key->sem);
+	ret = nvme_dhchap_validate_key(key);
+	if (!ret) {
+		count = key->type->read(key, buf, PAGE_SIZE);
+		if (count > 0) {
+			buf[count] = '\n';
+			count++;
+		}
+	}
+	up_read(&key->sem);
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+	return ret < 0 ? ret : count;
 }
 
 static ssize_t dhchap_secret_store(struct device *dev,
 		struct device_attribute *attr, const char *buf, size_t count)
 {
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
-	struct nvmf_ctrl_options *opts = ctrl->opts;
-	struct key *host_key = NULL;
+	struct key *key, *old_key;
 	char *dhchap_secret;
+	bool do_invalidate = false;
+	size_t len;
 
-	if (!ctrl->opts->dhchap_secret)
-		return -EINVAL;
-	if (count < 7)
+	if (!ctrl->opts->dhchap_key || !count)
 		return -EINVAL;
 
-	dhchap_secret = kzalloc(count + 1, GFP_KERNEL);
+	len = strcspn(buf, "\n");
+	dhchap_secret = kzalloc(len + 1, GFP_KERNEL);
 	if (!dhchap_secret)
 		return -ENOMEM;
-	memcpy(dhchap_secret, buf, count);
-	nvme_auth_stop(ctrl);
-	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
-		struct key *key;
-
-		key = nvme_auth_extract_key(dhchap_secret, count);
-		if (IS_ERR(key)) {
-			kfree_sensitive(dhchap_secret);
-			return PTR_ERR(key);
-		}
-		kfree_sensitive(opts->dhchap_secret);
-		opts->dhchap_secret = dhchap_secret;
-		host_key = ctrl->host_key;
-		mutex_lock(&ctrl->dhchap_auth_mutex);
-		ctrl->host_key = key;
-		mutex_unlock(&ctrl->dhchap_auth_mutex);
-	} else
+	memcpy(dhchap_secret, buf, len);
+	key = nvme_dhchap_psk_create(dhchap_secret, len);
+	if (IS_ERR(key)) {
 		kfree_sensitive(dhchap_secret);
+		return PTR_ERR(key);
+	}
+	mutex_lock(&ctrl->dhchap_auth_mutex);
+	old_key = ctrl->host_key;
+	if (old_key) {
+		/* invalidate old per-controller key */
+		if (key_serial(old_key) != key_serial(ctrl->opts->dhchap_key)) {
+			dev_dbg(ctrl->device, "invalidate host key %08x\n",
+				key_serial(old_key));
+			do_invalidate = true;
+		}
+	}
+	ctrl->host_key = key;
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+	kfree_sensitive(dhchap_secret);
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
 	flush_work(&ctrl->dhchap_auth_work);
 
-	if (host_key) {
-		key_invalidate(host_key);
-		key_put(host_key);
+	if (old_key) {
+		if (do_invalidate)
+			key_invalidate(old_key);
+		key_put(old_key);
 	}
 	return count;
 }
@@ -877,62 +898,125 @@ static ssize_t dhchap_ctrl_secret_show(struct device *dev,
 		struct device_attribute *attr, char *buf)
 {
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
-	struct nvmf_ctrl_options *opts = ctrl->opts;
+	struct key *key;
+	ssize_t count, ret;
 
-	if (!opts->dhchap_ctrl_secret)
+	mutex_lock(&ctrl->dhchap_auth_mutex);
+	key = ctrl->ctrl_key;
+	if (!key) {
+		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		return sysfs_emit(buf, "none\n");
-	return sysfs_emit(buf, "%s\n", opts->dhchap_ctrl_secret);
+	}
+	down_read(&key->sem);
+	ret = nvme_dhchap_validate_key(key);
+	if (!ret) {
+		count = key->type->read(key, buf, PAGE_SIZE);
+		if (count > 0) {
+			buf[count] = '\n';
+			count++;
+		}
+	}
+	up_read(&key->sem);
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+	return ret < 0 ? ret : count;
 }
 
 static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 		struct device_attribute *attr, const char *buf, size_t count)
 {
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
-	struct nvmf_ctrl_options *opts = ctrl->opts;
-	struct key *ctrl_key = NULL;
+	struct key *key, *old_key;
 	char *dhchap_secret;
+	bool do_invalidate = false;
+	size_t len;
 
-	if (!ctrl->opts->dhchap_ctrl_secret)
-		return -EINVAL;
-	if (count < 7)
-		return -EINVAL;
-	if (memcmp(buf, "DHHC-1:", 7))
+	if (!ctrl->opts->dhchap_ctrl_key || !count)
 		return -EINVAL;
 
-	dhchap_secret = kzalloc(count + 1, GFP_KERNEL);
+	len = strcspn(buf, "\n");
+	dhchap_secret = kzalloc(len + 1, GFP_KERNEL);
 	if (!dhchap_secret)
 		return -ENOMEM;
-	memcpy(dhchap_secret, buf, count);
-	nvme_auth_stop(ctrl);
-	if (strcmp(dhchap_secret, opts->dhchap_ctrl_secret)) {
-		struct key *key;
-
-		key = nvme_auth_extract_key(dhchap_secret, count);
-		if (IS_ERR(key)) {
-			kfree_sensitive(dhchap_secret);
-			return PTR_ERR(key);
-		}
-		kfree_sensitive(opts->dhchap_ctrl_secret);
-		opts->dhchap_ctrl_secret = dhchap_secret;
-		ctrl_key = ctrl->ctrl_key;
-		mutex_lock(&ctrl->dhchap_auth_mutex);
-		ctrl->ctrl_key = key;
-		mutex_unlock(&ctrl->dhchap_auth_mutex);
-	} else
+	memcpy(dhchap_secret, buf, len);
+	key = nvme_dhchap_psk_create(dhchap_secret, len);
+	if (IS_ERR(key)) {
 		kfree_sensitive(dhchap_secret);
+		return PTR_ERR(key);
+	}
+	mutex_lock(&ctrl->dhchap_auth_mutex);
+	old_key = ctrl->ctrl_key;
+	if (old_key) {
+		/* invalidate old per-controller key */
+		if (key_serial(old_key) != key_serial(ctrl->opts->dhchap_ctrl_key)) {
+			dev_dbg(ctrl->device, "invalidate ctrl key %08x\n",
+				key_serial(old_key));
+			do_invalidate = true;
+		}
+	}
+	ctrl->ctrl_key = key;
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+	kfree_sensitive(dhchap_secret);
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
 	flush_work(&ctrl->dhchap_auth_work);
 
-	if (ctrl_key) {
-		key_invalidate(ctrl_key);
-		key_put(ctrl_key);
+	if (old_key) {
+		if (do_invalidate)
+			key_invalidate(old_key);
+		key_put(old_key);
 	}
 	return count;
 }
-
 static DEVICE_ATTR_ADMIN_RW(dhchap_ctrl_secret);
+
+static ssize_t kxchap_host_key_show(struct device *dev,
+		struct device_attribute *attr, char *buf)
+{
+	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
+	struct key *key;
+	ssize_t count = 0, ret;
+
+	mutex_lock(&ctrl->dhchap_auth_mutex);
+	key = ctrl->host_key;
+	if (!key) {
+		mutex_unlock(&ctrl->dhchap_auth_mutex);
+		return 0;
+	}
+	down_read(&key->sem);
+	ret = nvme_dhchap_validate_key(key);
+	if (!ret)
+		count = sysfs_emit(buf, "0x%08x\n",
+				   key_serial(key));
+	up_read(&key->sem);
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+	return ret < 0 ? ret : count;
+}
+static DEVICE_ATTR_ADMIN_RO(kxchap_host_key);
+
+static ssize_t kxchap_ctrl_key_show(struct device *dev,
+		struct device_attribute *attr, char *buf)
+{
+	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
+	struct key *key;
+	ssize_t count = 0, ret;
+
+	mutex_lock(&ctrl->dhchap_auth_mutex);
+	key = ctrl->ctrl_key;
+	if (!key) {
+		mutex_unlock(&ctrl->dhchap_auth_mutex);
+		return 0;
+	}
+	down_read(&key->sem);
+	ret = nvme_dhchap_validate_key(key);
+	if (!ret)
+		count = sysfs_emit(buf, "0x%08x\n",
+				   key_serial(key));
+	up_read(&key->sem);
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+	return ret < 0 ? ret : count;
+}
+static DEVICE_ATTR_ADMIN_RO(kxchap_ctrl_key);
 #endif
 
 static struct attribute *nvme_dev_attrs[] = {
@@ -964,6 +1048,8 @@ static struct attribute *nvme_dev_attrs[] = {
 #ifdef CONFIG_NVME_HOST_AUTH
 	&dev_attr_dhchap_secret.attr,
 	&dev_attr_dhchap_ctrl_secret.attr,
+	&dev_attr_kxchap_host_key.attr,
+	&dev_attr_kxchap_ctrl_key.attr,
 #endif
 	&dev_attr_adm_passthru_err_log_enabled.attr,
 	NULL
@@ -994,6 +1080,10 @@ static umode_t nvme_dev_attrs_are_visible(struct kobject *kobj,
 		return 0;
 	if (a == &dev_attr_dhchap_ctrl_secret.attr && !ctrl->opts)
 		return 0;
+	if (a == &dev_attr_kxchap_host_key.attr && !ctrl->opts)
+		return 0;
+	if (a == &dev_attr_kxchap_ctrl_key.attr && !ctrl->opts)
+		return 0;
 #endif
 
 	return a->mode;

-- 
2.51.0

