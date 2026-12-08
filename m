Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732517;
	b=S9/2lWmKPe+VvEV1oFV5ntBn8vDTSVgqwY+IBAY5vWrQXC+15uL1duxHov2KM/+C4/HL
	 i295O4gg5FtuTA/JG0O2SZDwzMp99JM+MlYnilLvlfcTk3DHvl+7Bp5hz7lwAw61jr/Go
	 vI+XOdg7boU+f24G3ErJN035C3hy/etmYjyBY4Q3k4G3Xt16AtrV/frpJtQzm9LD0I34Z
	 jwBPCc3QZOY7xcBwWjrOb9jLg2FAB9wH7wtjIe+IjTu2tSUpD2d+7zDxI1enX0V267+yH
	 +1Tq16qTXXFT0MV4XFGENs0AWPtrcc6beCzqUYTzQiKrAfr4ukoAs04pVjhOLv9dlUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732517;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jSHlAa8wVfpeWcGhUPbz8a4lozvFlA1qFiNchuglmj0=;
	b=utyMaI+LvKHbuXL5imxqpFBxOTmLNboaCS/LiYG3ARuzIWucwpIcpwL+E9WuQIfFIEq7
	 ByZibRcRUWky8k6LN1MW4Z8gLAf/FDJl1xBXSNavUNaCV12kyLjEv+LgY4HybdHytgypU
	 mHog0Xn48h1Sg6ldDt2T5sjn0+9/CmRvLMclVcev+d2pq/ic97BMom9oDVFo24x7XObSv
	 xUF7F3VuhMZv/nIZAEgJQXY6jpx1TSZFlcLO+TUGG4fRI+NtXwxd+edo9pdsKR0RDDNoj
	 1QTXl6rWOUDMDeo3pPq1yBHK2+Cz+oUDoTms5Y6fQNSSXF/dsqqpgV8CE4nPmfOLEKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXKk5W9L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D423C606A31D;
	Tue,  8 Dec 2026 12:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXKk5W9L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E41D1F00A04;
	Tue,  8 Dec 2026 12:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732517;
	bh=jSHlAa8wVfpeWcGhUPbz8a4lozvFlA1qFiNchuglmj0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aXKk5W9LkRyibTD1zCwni/4aZEaeb0rS2GD5t6hdFkEmprvWSzoIjT3ylxTw6SbX/
	 zbmcH1x6FS+bOm2DwRE77Nps4rcXeyNAyzIhAsGyBZRKi+6ggEScE02YoNbuVJruEQ
	 fHduhyGxo2VubkTRe6vZprv26WXNh/TCztQhLYJcPIK/6HXxpN2RkLHaOV6ow3Asd1
	 V5TBENdZ7Vfk7+7mUsAmIp2lVqFEwGF8n14425OKxtAZXJ3untoCBmHjx5Auv2CPCL
	 XY5McgwWtZXKY5wD6dd0MQOpa0do20dGObCQsCqm9YCI+ikziL4wI8/ftNuOs5/uV5
	 ieJ33ggElv2Jg==
From: Hannes Reinecke <hare@kernel.org>
Date: Tue, 08 Dec 2026 13:21:10 +0100
Subject: [PATCH v8 08/15] nvme: parse dhchap keys during option parsing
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
Message-Id: <20261208-dhchap-keyring-v4-v8-8-78b559207d47@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=23627;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=V7/5o3eAvQx9U08x+c9YyOJHgdlpqS+H2oIzyw+e9WQ=;
 b=DiPOiOO2bZdlop47I4wRj8s+Vgs5I5Mq0TaMx705nnLlkmzZEXFgcup+I2SMHgOZ+L3xodWrU
 6r42zW1BWmKAFukon0jYlIMA3DRUYr5FKGVuCSo0OI+uJhzXOcj00zw
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

We really should parse the dhchap keys during option parsing to avoid
having to pass around the plain dhchap secret. During options parsing
we will create a 'dhchap' key with a random UUID as description, and
store the key serial in the 'opts' structure.
This simplifies key handling as we don't need to pass around the key
itself, but rather lookup and validate the key by serial number before
accessing the key data.
This patch also creates two new sysfs attributes 'dhchap_key' and
'dhchap_ctrl_key' which will contain the key serial of the respective
keys.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 Documentation/ABI/stable/sysfs-nvme  |  10 ++
 drivers/nvme/common/keyring.c        |   3 +-
 drivers/nvme/common/keytype_dhchap.c |  20 +++-
 drivers/nvme/host/auth.c             | 109 ++++++++++++-------
 drivers/nvme/host/fabrics.c          |  77 +++++++++-----
 drivers/nvme/host/fabrics.h          |   8 +-
 drivers/nvme/host/sysfs.c            | 198 ++++++++++++++++++++++++++---------
 include/linux/nvme-keyring.h         |   5 +
 8 files changed, 312 insertions(+), 118 deletions(-)

diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
index 1826df9161d24db41287811df30c65ee6ed550ce..725499309ab4dfbdb4b0b50813b901f1a1b184dc 100644
--- a/Documentation/ABI/stable/sysfs-nvme
+++ b/Documentation/ABI/stable/sysfs-nvme
@@ -166,7 +166,9 @@ Description:
 		sqsize: Shows the submission queue size for this controller.
 
 What:		/sys/class/nvme/nvmeX/dhchap_secret
+What:		/sys/class/nvme/nvmeX/dhchap_key
 What:		/sys/class/nvme/nvmeX/dhchap_ctrl_secret
+What:		/sys/class/nvme/nvmeX/dhchap_ctrl_key
 Date:		June 2022
 KernelVersion:	6.0
 Contact:	Hannes Reinecke <hare@suse.de>
@@ -176,10 +178,18 @@ Description:
 		Writing must use the "DHHC-1:" key format and triggers
 		re-authentication.
 
+		dhchap_key: Shows the key serial of the key containing
+		the DH-HMAC-CHAP secret for this controller.
+		Reading returns "none" if not set.
+
 		dhchap_ctrl_secret: Shows or sets the controller
 		DH-HMAC-CHAP secret for bidirectional authentication.
 		Same format as dhchap_secret.
 
+		dhchap_ctrl_key: Shows the key serial of the key containing
+		the DH-HMAC-CHAP controller secret for bidirectional authentication.
+		Reading returns "none" if not set.
+
 		Only available when CONFIG_NVME_HOST_AUTH is enabled and
 		for fabrics controllers.
 
diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
index f162455b66a5ae603c0b35aea97df9b931987262..7b6d6bb0c18e96469a5b58d24c355d3c587e8852 100644
--- a/drivers/nvme/common/keyring.c
+++ b/drivers/nvme/common/keyring.c
@@ -172,7 +172,8 @@ EXPORT_SYMBOL_GPL(nvme_tls_psk_default);
  * @data: Key data
  * @data_len: Length of @data
  *
- * Creates a new DH-HMAC-CHAP key with a random UUID as the key identity.
+ * Creates a new DH-HMAC-CHAP key in the default .nvme keyring
+ * with a random UUID as the key identity.
  * Returns the new key or an error pointer on failure.
  */
 struct key *nvme_dhchap_psk_create(const char *data, size_t data_len)
diff --git a/drivers/nvme/common/keytype_dhchap.c b/drivers/nvme/common/keytype_dhchap.c
index 2f43517e38bc1a1827e488aa32a90d799322e815..f73ac6de6d5d99690af380a762d3ece82dc0e600 100644
--- a/drivers/nvme/common/keytype_dhchap.c
+++ b/drivers/nvme/common/keytype_dhchap.c
@@ -224,7 +224,10 @@ static struct key_type nvme_dhchap_psk_key_type = {
  * nvme_dhchap_psk_lookup - Lookup DH-HMAC-CHAP key
  * @identity: key identity to search
  *
- * Looks up a key with identity @identity from the .nvme keyring.
+ * Looks up a key with identity @identity from the .nvme.
+ * Other keyrings might be linked into the .nvme keyring
+ * to facilitate lookup from there keyring in addition
+ * to the default .nvme keyring.
  * Returns the key or an error pointer if not found.
  */
 struct key *nvme_dhchap_psk_lookup(const char *identity)
@@ -252,6 +255,21 @@ struct key *nvme_dhchap_psk_lookup(const char *identity)
 }
 EXPORT_SYMBOL_GPL(nvme_dhchap_psk_lookup);
 
+int nvme_dhchap_validate_key(struct key *key)
+{
+	int ret;
+
+	if (!key)
+		return -ENOKEY;
+	down_read(&key->sem);
+	ret = key_validate(key);
+	if (!ret && key->type != &nvme_dhchap_psk_key_type)
+		ret = -EKEYREJECTED;
+	up_read(&key->sem);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(nvme_dhchap_validate_key);
+
 u8 nvme_dhchap_psk_hash(struct key *key)
 {
 	const struct user_key_payload *upayload;
diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
index 16adcda9a951a6f5120003d703373ce3d103339e..02eaf947b14925cd3bc806b6d22ab6cd0e0251eb 100644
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
@@ -1029,38 +1024,95 @@ static void nvme_ctrl_auth_work(struct work_struct *work)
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
+	struct key *host_key, *ctrl_key = NULL;
 	int i, ret;
 
 	mutex_init(&ctrl->dhchap_auth_mutex);
 	INIT_WORK(&ctrl->dhchap_auth_work, nvme_ctrl_auth_work);
 	if (!ctrl->opts)
 		return 0;
-	ctrl->host_key = nvme_auth_extract_key(ctrl->opts->dhchap_secret,
-				strlen(ctrl->opts->dhchap_secret));
-	if (IS_ERR(ctrl->host_key)) {
-		ret = PTR_ERR(ctrl->host_key);
-		ctrl->host_key = NULL;
+	if (!ctrl->opts->dhchap_key) {
+		nvme_auth_clear_host_key(ctrl);
+		nvme_auth_clear_ctrl_key(ctrl);
+		return 0;
+	}
+
+	host_key = key_lookup(ctrl->opts->dhchap_key);
+	if (IS_ERR(host_key)) {
+		pr_warn("dhchap host key %08x not present\n",
+			ctrl->opts->dhchap_key);
+		return PTR_ERR(host_key);
+	}
+	ret = nvme_dhchap_validate_key(host_key);
+	if (ret) {
+		pr_warn("dhchap host key %08x invalid\n",
+			key_serial(host_key));
+		key_put(host_key);
 		return ret;
 	}
 
-	ctrl->ctrl_key = nvme_auth_extract_key(ctrl->opts->dhchap_ctrl_secret,
-				strlen(ctrl->opts->dhchap_ctrl_secret));
-	if (IS_ERR(ctrl->ctrl_key)) {
-		ret = PTR_ERR(ctrl->ctrl_key);
-		ctrl->ctrl_key = NULL;
-		goto err_free_dhchap_secret;
+	if (ctrl->opts->dhchap_ctrl_key) {
+		ctrl_key = key_lookup(ctrl->opts->dhchap_ctrl_key);
+		if (IS_ERR(ctrl_key)) {
+			pr_warn("dhchap ctrl key %08x not present\n",
+				ctrl->opts->dhchap_ctrl_key);
+			key_put(host_key);
+			return PTR_ERR(ctrl_key);
+		}
+		ret = nvme_dhchap_validate_key(ctrl_key);
+		if (ret) {
+			pr_warn("dhchap ctrl key %08x invalid\n",
+				key_serial(ctrl_key));
+			key_put(ctrl_key);
+			key_put(host_key);
+			return -EKEYREVOKED;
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
@@ -1072,13 +1124,6 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 	}
 
 	return 0;
-err_free_dhchap_ctrl_secret:
-	key_put(ctrl->ctrl_key);
-	ctrl->ctrl_key = NULL;
-err_free_dhchap_secret:
-	key_put(ctrl->host_key);
-	ctrl->host_key = NULL;
-	return ret;
 }
 EXPORT_SYMBOL_GPL(nvme_auth_init_ctrl);
 
@@ -1097,14 +1142,8 @@ void nvme_auth_free(struct nvme_ctrl *ctrl)
 			nvme_auth_free_dhchap(&ctrl->dhchap_ctxs[i]);
 		kvfree(ctrl->dhchap_ctxs);
 	}
-	if (ctrl->host_key) {
-		key_put(ctrl->host_key);
-		ctrl->host_key = NULL;
-	}
-	if (ctrl->ctrl_key) {
-		key_put(ctrl->ctrl_key);
-		ctrl->ctrl_key = NULL;
-	}
+	nvme_auth_clear_host_key(ctrl);
+	nvme_auth_clear_ctrl_key(ctrl);
 }
 EXPORT_SYMBOL_GPL(nvme_auth_free);
 
diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index 1f732ea2fd0c8c2e23c82b3fcc710a77759990f6..fdf0473ed2560d6736798d8f7f72f0404f8c1bb8 100644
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
@@ -725,6 +727,7 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 {
 	substring_t args[MAX_OPT_ARGS];
 	char *options, *o, *p;
+	char *host_secret = NULL, *ctrl_secret = NULL;
 	int token, ret = 0;
 	size_t nqnlen  = 0;
 	int ctrl_loss_tmo = NVMF_DEF_CTRL_LOSS_TMO, key_id;
@@ -746,6 +749,8 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 	opts->tls_key = NULL;
 	opts->keyring = NULL;
 	opts->concat = false;
+	opts->dhchap_key = 0;
+	opts->dhchap_ctrl_key = 0;
 
 	options = o = kstrdup(buf, GFP_KERNEL);
 	if (!options)
@@ -1028,14 +1033,8 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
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
@@ -1043,14 +1042,8 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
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
@@ -1094,6 +1087,45 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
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
+		pr_debug("lookup dhchap host secret '%s'\n", host_secret);
+		key = nvme_auth_extract_key(host_secret, strlen(host_secret));
+		if (IS_ERR(key)) {
+			ret = PTR_ERR(key);
+			goto out;
+		}
+		pr_debug("using dhchap host key %08x\n", key_serial(key));
+		opts->dhchap_key = key_serial(key);
+		key_put(key);
+#endif
+	}
+	if (ctrl_secret) {
+#ifdef CONFIG_NVME_HOST_AUTH
+		if (!opts->dhchap_key) {
+			ret = -EINVAL;
+			goto out;
+		}
+		pr_debug("lookup dhchap ctrl secret '%s'\n", ctrl_secret);
+		key = nvme_auth_extract_key(ctrl_secret, strlen(ctrl_secret));
+		if (IS_ERR(key)) {
+			ret = PTR_ERR(key);
+			goto out;
+		}
+		pr_debug("using dhchap ctrl key %08x\n", key_serial(key));
+		opts->dhchap_ctrl_key = key_serial(key);
+		key_put(key);
+#endif
+	}
+
 	if (opts->concat) {
 		if (opts->tls) {
 			pr_err("Secure concatenation over TLS is not supported\n");
@@ -1105,21 +1137,16 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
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
@@ -1312,8 +1339,6 @@ void nvmf_free_options(struct nvmf_ctrl_options *opts)
 	kfree(opts->subsysnqn);
 	kfree(opts->host_traddr);
 	kfree(opts->host_iface);
-	kfree_sensitive(opts->dhchap_secret);
-	kfree_sensitive(opts->dhchap_ctrl_secret);
 	kfree(opts);
 }
 EXPORT_SYMBOL_GPL(nvmf_free_options);
diff --git a/drivers/nvme/host/fabrics.h b/drivers/nvme/host/fabrics.h
index caf5503d0833296aa03c028c0199cf92cc409edc..49a6f6b6833a852a55e3bd3a3fbf3f1ca3e8c5d0 100644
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
+	key_serial_t		dhchap_key;
+	key_serial_t		dhchap_ctrl_key;
 	struct key		*keyring;
 	struct key		*tls_key;
 	bool			tls;
diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index f42639bdd0bf5b05917d0a676906dde325f465f9..1dcf1bcb5d4c8245d8d200506ed80ac7099cb545 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -6,6 +6,8 @@
  */
 
 #include <linux/nvme-auth.h>
+#include <linux/nvme-keyring.h>
+#include <linux/key-type.h>
 #include <linux/blkdev.h>
 
 #include "nvme.h"
@@ -818,47 +820,67 @@ static ssize_t dhchap_secret_show(struct device *dev,
 		struct device_attribute *attr, char *buf)
 {
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
-	struct nvmf_ctrl_options *opts = ctrl->opts;
+	struct key *key;
+	ssize_t count;
 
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
+	if (key_validate(key))
+		count = sysfs_emit(buf, "<invalidated>\n");
+	else {
+		count = key->type->read(key, buf, PAGE_SIZE);
+		if (count > 0) {
+			buf[count] = '\n';
+			count++;
+		}
+	}
+	up_read(&key->sem);
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+	return count;
 }
 
 static ssize_t dhchap_secret_store(struct device *dev,
 		struct device_attribute *attr, const char *buf, size_t count)
 {
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
-	struct nvmf_ctrl_options *opts = ctrl->opts;
+	struct key *key, *old_key;
 	char *dhchap_secret;
+	size_t len;
 
-	if (!ctrl->opts->dhchap_secret)
-		return -EINVAL;
-	if (count < 7)
+	if (!ctrl->host_key || !count)
 		return -EINVAL;
 
-	dhchap_secret = kzalloc(count + 1, GFP_KERNEL);
+	len = strcspn(buf, "\n");
+	dhchap_secret = kzalloc(len + 1, GFP_KERNEL);
 	if (!dhchap_secret)
 		return -ENOMEM;
-	memcpy(dhchap_secret, buf, count);
+	memcpy(dhchap_secret, buf, len);
 	nvme_auth_stop(ctrl);
-	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
-		struct key *key, *host_key;
 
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
-		key_put(host_key);
-	} else
+	key = nvme_auth_extract_key(dhchap_secret, len);
+	if (IS_ERR(key)) {
 		kfree_sensitive(dhchap_secret);
+		return PTR_ERR(key);
+	}
+	mutex_lock(&ctrl->dhchap_auth_mutex);
+	old_key = ctrl->host_key;
+	if (old_key && key_serial(old_key) == key_serial(key)) {
+		dev_warn(ctrl->device, "using existing key %08x\n",
+			 key_serial(old_key));
+		key_revoke(key);
+		old_key = key;
+	} else {
+		ctrl->host_key = key;
+	}
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+	key_put(old_key);
+	kfree_sensitive(dhchap_secret);
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
@@ -872,49 +894,67 @@ static ssize_t dhchap_ctrl_secret_show(struct device *dev,
 		struct device_attribute *attr, char *buf)
 {
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
-	struct nvmf_ctrl_options *opts = ctrl->opts;
+	struct key *key;
+	ssize_t count;
 
-	if (!opts->dhchap_ctrl_secret)
+	mutex_lock(&ctrl->dhchap_auth_mutex);
+	key = ctrl->ctrl_key;
+	if (!key) {
+		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		return sysfs_emit(buf, "none\n");
-	return sysfs_emit(buf, "%s\n", opts->dhchap_ctrl_secret);
+	}
+	down_read(&key->sem);
+	if (key_validate(key))
+		count = sysfs_emit(buf, "<invalidated>\n");
+	else {
+		count = key->type->read(key, buf, PAGE_SIZE);
+		if (count > 0) {
+			buf[count] = '\n';
+			count++;
+		}
+	}
+	up_read(&key->sem);
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+	return count;
 }
 
 static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 		struct device_attribute *attr, const char *buf, size_t count)
 {
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
-	struct nvmf_ctrl_options *opts = ctrl->opts;
+	struct key *key, *old_key;
 	char *dhchap_secret;
+	size_t len;
 
-	if (!ctrl->opts->dhchap_ctrl_secret)
-		return -EINVAL;
-	if (count < 7)
-		return -EINVAL;
-	if (memcmp(buf, "DHHC-1:", 7))
+	if (!ctrl->ctrl_key || !count)
 		return -EINVAL;
 
-	dhchap_secret = kzalloc(count + 1, GFP_KERNEL);
+	len = strcspn(buf, "\n");
+	dhchap_secret = kzalloc(len + 1, GFP_KERNEL);
 	if (!dhchap_secret)
 		return -ENOMEM;
-	memcpy(dhchap_secret, buf, count);
+	memcpy(dhchap_secret, buf, len);
 	nvme_auth_stop(ctrl);
-	if (strcmp(dhchap_secret, opts->dhchap_ctrl_secret)) {
-		struct key *key, *ctrl_key;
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
-		key_put(ctrl_key);
-	} else
+	key = nvme_auth_extract_key(dhchap_secret, len);
+	if (IS_ERR(key)) {
 		kfree_sensitive(dhchap_secret);
+		return PTR_ERR(key);
+	}
+	mutex_lock(&ctrl->dhchap_auth_mutex);
+	old_key = ctrl->ctrl_key;
+	if (old_key && key_serial(old_key) == key_serial(key)) {
+		dev_warn(ctrl->device, "using existing ctrl key %08x\n",
+			 key_serial(old_key));
+		old_key = key;
+	} else {
+		dev_dbg(ctrl->device, "revoke ctrl key %08x\n",
+				key_serial(old_key));
+		key_revoke(old_key);
+		ctrl->ctrl_key = key;
+	}
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+	key_put(old_key);
+	kfree_sensitive(dhchap_secret);
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
@@ -923,6 +963,56 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 }
 
 static DEVICE_ATTR_ADMIN_RW(dhchap_ctrl_secret);
+
+static ssize_t dhchap_key_show(struct device *dev,
+		struct device_attribute *attr, char *buf)
+{
+	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
+	struct key *key;
+	ssize_t count = 0;
+
+	mutex_lock(&ctrl->dhchap_auth_mutex);
+	key = ctrl->host_key;
+	if (!key) {
+		mutex_unlock(&ctrl->dhchap_auth_mutex);
+		return sysfs_emit(buf, "none\n");
+	}
+	down_read(&key->sem);
+	if (key_validate(key))
+		count = sysfs_emit(buf, "<invalidated>\n");
+	else
+		count = sysfs_emit(buf, "%08x\n",
+				   key_serial(key));
+	up_read(&key->sem);
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+	return count;
+}
+static DEVICE_ATTR_ADMIN_RO(dhchap_key);
+
+static ssize_t dhchap_ctrl_key_show(struct device *dev,
+		struct device_attribute *attr, char *buf)
+{
+	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
+	struct key *key;
+	ssize_t count = 0;
+
+	mutex_lock(&ctrl->dhchap_auth_mutex);
+	key = ctrl->ctrl_key;
+	if (!key) {
+		mutex_unlock(&ctrl->dhchap_auth_mutex);
+		return sysfs_emit(buf, "none\n");
+	}
+	down_read(&key->sem);
+	if (key_validate(key))
+		count = sysfs_emit(buf, "<invalidated>\n");
+	else
+		count = sysfs_emit(buf, "%08x\n",
+				   key_serial(key));
+	up_read(&key->sem);
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+	return count;
+}
+static DEVICE_ATTR_ADMIN_RO(dhchap_ctrl_key);
 #endif
 
 static struct attribute *nvme_dev_attrs[] = {
@@ -954,6 +1044,8 @@ static struct attribute *nvme_dev_attrs[] = {
 #ifdef CONFIG_NVME_HOST_AUTH
 	&dev_attr_dhchap_secret.attr,
 	&dev_attr_dhchap_ctrl_secret.attr,
+	&dev_attr_dhchap_key.attr,
+	&dev_attr_dhchap_ctrl_key.attr,
 #endif
 	&dev_attr_adm_passthru_err_log_enabled.attr,
 	NULL
@@ -984,6 +1076,10 @@ static umode_t nvme_dev_attrs_are_visible(struct kobject *kobj,
 		return 0;
 	if (a == &dev_attr_dhchap_ctrl_secret.attr && !ctrl->opts)
 		return 0;
+	if (a == &dev_attr_dhchap_key.attr && !ctrl->opts)
+		return 0;
+	if (a == &dev_attr_dhchap_ctrl_key.attr && !ctrl->opts)
+		return 0;
 #endif
 
 	return a->mode;
diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
index 388200a8608db937abaa72be34f8b520252d6b8d..caf652af13e693e20fee254ec5151806ce43098b 100644
--- a/include/linux/nvme-keyring.h
+++ b/include/linux/nvme-keyring.h
@@ -28,6 +28,7 @@ static inline int nvme_tls_psk_validate_key(struct key *key)
 #if IS_ENABLED(CONFIG_NVME_KEYTYPE_DHCHAP)
 struct key *nvme_dhchap_psk_lookup(const char *identity);
 u8 nvme_dhchap_psk_hash(struct key *key);
+int nvme_dhchap_validate_key(struct key *key);
 #else
 static inline struct key *nvme_dhchap_psk_lookup(const char *identity)
 {
@@ -37,6 +38,10 @@ static inline u8 nvme_dhchap_psk_hash(struct key *key)
 {
 	return 0;
 }
+static inline int nvme_dhchap_validate_key(struct key *key)
+{
+	return 0;
+}
 #endif
 #if IS_ENABLED(CONFIG_NVME_KEYRING)
 

-- 
2.51.0

