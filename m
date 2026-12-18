Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586308;
	b=x3gCsDfQqhpKh0SEbTXtZ+TAu5RADKKLNn+rDwYliOAdEG/jdRBHNLR51AsKk2Yqnsm3
	 WC3YAKMFEneJVpnZR0EhmQLh9cjVwZOBT72BMrNRbGM4l2RL60vgGYUpimGf3iNB+LX/U
	 32R5kzYxFy/8eud+D8T6lKpTJTI6BtgW5VHUalcLGeSD0Oa9ZxyjlqtelLzhG1v8TmlAJ
	 j76RFO+ZBENBgbjRs5pETd9B0RP2a9qrGl7RoKFW5BZwG5BauSvc34P0tYwCeRE8nhFg6
	 b3bsSvKtFivNniMooOzc2/c+KGTzUk9mhr8YMsCuU0HRzHyt3fJ4L8kQqZ1LYZRByeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586308;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ALOcjJOyHgPhHLpRaK+519SJG34VEQSgMbm46TkU0sc=;
	b=XXN7U6rv6+BYnYibnZglLjSxjA9p/HiVHyNnO9ASoCw5F4c0acTwxUK1Pz1Fnw88FFqB
	 IP6KkxNpmLYBeQtVP1MyTMUlGVQAvS9IqXM8dRN8C9310BHHnh8KvzoMOuQXxaq1zzst2
	 tlA8/DmEVG1ppN0LuiQkINPTtDaverjvqfi/3FWVzLPj5J1lODasJotD5JTsf+Qqpwsw/
	 xxeSgigxYwH6hRxzPkq2KVfvTxfPFsN5+9kqT6qL1vOPdAbyY43/CD7aGFR4IqNRoIC2B
	 4Dai9/XL81JAO8OO2zDVJca/3G+AtZ9OiYFhFbw/mdWKiinLa455JoJ2uXtKRAnEV8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="et6T7/n6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD07606A32F;
	Fri, 18 Dec 2026 09:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=et6T7/n6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 613741F000DA;
	Fri, 18 Dec 2026 09:31:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586308;
	bh=ALOcjJOyHgPhHLpRaK+519SJG34VEQSgMbm46TkU0sc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=et6T7/n6d6U1MeWcRPccdQ4NPN8poy/64g6Wjb3uqKCwG+wJl6r0b1GTwgpG6FHyf
	 Yt7Z65mNcJE8pWZAgPF5Mm3KlX0qlg8IW0aVgBDbVUnOW1PIAJuHjicu84ECP9xKaD
	 +ny6jL2gzQHY6v1hxNk3VXoITlUVDK6OnY2W88Pxe4AOuLslX+NrPmaE5nQTkcFEld
	 2b218YG/tcM0Tm5g2qpz2voxrKHGKF18PQ8oBM7Yx3xasGOdH6BAMa5OM6iqX8cOYF
	 axWBK0tMZXNIxCaPsM/nuN5Zpq+mug/Lc0TbtBIK6Qsni4Q4GwAYccmXqlUuertgU0
	 9RKThPeSQJHfA==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 10:30:44 +0100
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
Message-Id: <20261218-dhchap-keyring-v4-v10-9-12bb3090bc9a@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797586262; l=21664;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=/zoRzdl8VBT7Qi85Fl4CPvhZ7F7BICiRXKYjlA4gTXc=;
 b=yK2J5eFKLj84CeCZutzxbEsX6HTuPN5Sd9M1Vfjd6DrYPho+zp8Rs79K5cjqA87AodwnLLry7
 xMx7nTR1aszBDi7aAhWfEhAyaevvYQc+rP+fK+EIxUjUZCQnIenRUP7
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
 Documentation/ABI/stable/sysfs-nvme |  22 +++-
 drivers/nvme/host/auth.c            | 116 +++++++++++--------
 drivers/nvme/host/fabrics.c         |  75 ++++++++-----
 drivers/nvme/host/fabrics.h         |   8 +-
 drivers/nvme/host/sysfs.c           | 214 +++++++++++++++++++++++++-----------
 5 files changed, 293 insertions(+), 142 deletions(-)

diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
index 1826df9161d24db41287811df30c65ee6ed550ce..eb1cf2acf72f92ec65ada40ecea0fad0bc8b76a5 100644
--- a/Documentation/ABI/stable/sysfs-nvme
+++ b/Documentation/ABI/stable/sysfs-nvme
@@ -172,7 +172,8 @@ KernelVersion:	6.0
 Contact:	Hannes Reinecke <hare@suse.de>
 Description:
 		dhchap_secret: Shows or sets the host DH-HMAC-CHAP secret
-		for this controller. Reading returns "none" if not set.
+		for this controller. Reading returns "none" if not set
+		or an error if the key holding the secret is invalid.
 		Writing must use the "DHHC-1:" key format and triggers
 		re-authentication.
 
@@ -183,6 +184,25 @@ Description:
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
diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
index bec593cba7cd70c1abd775eea30f1c3fbddf1362..ba1408d951a13a38d5262009de7864c2d36c426e 100644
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
-	if (secret_len) {
-		ctrl->host_key = nvme_auth_extract_key(secret, secret_len);
-		if (IS_ERR(ctrl->host_key)) {
-			ret = PTR_ERR(ctrl->host_key);
-			ctrl->host_key = NULL;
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
+		return ret;
+	}
+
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
 			return ret;
 		}
 	}
-	secret = ctrl->opts->dhchap_ctrl_secret;
-	secret_len = secret ? strlen(secret) : 0;
-	if (ctrl->host_key && secret_len) {
-		ctrl->ctrl_key = nvme_auth_extract_key(secret, secret_len);
-		if (IS_ERR(ctrl->ctrl_key)) {
-			ret = PTR_ERR(ctrl->ctrl_key);
-			ctrl->ctrl_key = NULL;
-			goto err_free_dhchap_secret;
-		}
+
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
 	}
 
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
index 76692a000023b1484e13858f0de3a0f39f7beb86..dcc7b657af4e6efda917b18d9eccd0149860da69 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -6,6 +6,8 @@
  */
 
 #include <linux/nvme-auth.h>
+#include <linux/nvme-keyring.h>
+#include <linux/key-type.h>
 #include <linux/blkdev.h>
 
 #include "nvme.h"
@@ -818,57 +820,75 @@ static ssize_t dhchap_secret_show(struct device *dev,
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
-	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
-		struct key *key;
-
-		key = nvme_auth_extract_key(dhchap_secret, count);
-		if (IS_ERR(key)) {
-			kfree_sensitive(dhchap_secret);
-			return PTR_ERR(key);
-		}
-		kfree_sensitive(opts->dhchap_secret);
-		nvme_auth_stop(ctrl);
-		opts->dhchap_secret = dhchap_secret;
-		host_key = ctrl->host_key;
-		mutex_lock(&ctrl->dhchap_auth_mutex);
-		ctrl->host_key = key;
-		mutex_unlock(&ctrl->dhchap_auth_mutex);
-	} else {
+	memcpy(dhchap_secret, buf, len);
+	key = nvme_dhchap_psk_create(dhchap_secret, len);
+	if (IS_ERR(key)) {
 		kfree_sensitive(dhchap_secret);
-		nvme_auth_stop(ctrl);
+		return PTR_ERR(key);
 	}
+	nvme_auth_stop(ctrl);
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
@@ -879,64 +899,126 @@ static ssize_t dhchap_ctrl_secret_show(struct device *dev,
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
-	if (strcmp(dhchap_secret, opts->dhchap_ctrl_secret)) {
-		struct key *key;
-
-		key = nvme_auth_extract_key(dhchap_secret, count);
-		if (IS_ERR(key)) {
-			kfree_sensitive(dhchap_secret);
-			return PTR_ERR(key);
-		}
-		kfree_sensitive(opts->dhchap_ctrl_secret);
-		nvme_auth_stop(ctrl);
-		opts->dhchap_ctrl_secret = dhchap_secret;
-		ctrl_key = ctrl->ctrl_key;
-		mutex_lock(&ctrl->dhchap_auth_mutex);
-		ctrl->ctrl_key = key;
-		mutex_unlock(&ctrl->dhchap_auth_mutex);
-	} else {
+	memcpy(dhchap_secret, buf, len);
+	key = nvme_dhchap_psk_create(dhchap_secret, len);
+	if (IS_ERR(key)) {
 		kfree_sensitive(dhchap_secret);
-		nvme_auth_stop(ctrl);
+		return PTR_ERR(key);
+	}
+	nvme_auth_stop(ctrl);
+	mutex_lock(&ctrl->dhchap_auth_mutex);
+	old_key = ctrl->ctrl_key;
+	if (old_key) {
+		/* invalidate old per-controller key */
+		if (key_serial(old_key) != key_serial(ctrl->opts->dhchap_ctrl_key)) {
+			dev_dbg(ctrl->device, "invalidate ctrl key %08x\n",
+				key_serial(old_key));
+			do_invalidate = true;
+		}
 	}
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
@@ -968,6 +1050,8 @@ static struct attribute *nvme_dev_attrs[] = {
 #ifdef CONFIG_NVME_HOST_AUTH
 	&dev_attr_dhchap_secret.attr,
 	&dev_attr_dhchap_ctrl_secret.attr,
+	&dev_attr_kxchap_host_key.attr,
+	&dev_attr_kxchap_ctrl_key.attr,
 #endif
 	&dev_attr_adm_passthru_err_log_enabled.attr,
 	NULL
@@ -998,6 +1082,10 @@ static umode_t nvme_dev_attrs_are_visible(struct kobject *kobj,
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

