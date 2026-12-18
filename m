Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598771;
	b=z1f0lYAZfJtMicG9jcPD2+X4+oMzaiesSdYOeDpMVAaMLKCxRst1Bb/8sZETyxTIDrto
	 qFgKZzmhgRUR26IispAJoXVj6ttt3FAexT8zR7FGSoaB62V4JJWbTCmOmj6inhBxpjwwE
	 McZhcCAn3WrYKkNXt4zQGKWRFIm0PdYmXoj5pJuyWZ8oRncbAn5/lrXNNMzgZcaqQ8J0F
	 LozpMPajjnlNsZQxmTOq/7iEqGXz4gh5wD9qagqxVCPzLtWMfkEOP3iIIK9M1Ih35XDxz
	 i8viNbAcP+NjxDLGBgIiihkWzUTxLbuOxVAGS+ypF39oHSQhQgJC3Q/ZfZTOEO5eulA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598771;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mhNAk4AR6XjgnU10fzhuASvI3eNu0/tz4BDbH0pTfI0=;
	b=KBoXXqE9g7KyatgRN4Lpv/kubQKofD7rYlE1qLpNmOt9BbqIPRMMPJp71Sau28fSgz9C
	 PbCvXWEe34m8V+cW6O0WfAv2/5p3Pi2qr6WQ/iHt0Di2r2x4D7QXADUNdPtn9zMpqVBaD
	 NTD0E5+umDpM2g4rdAF8SMQNr/C75jRT34fBSZDC64QKDXDNjvt9kLb8cZvVf3wdoJsty
	 4PSUa5F065sSrPYjvXw6URsjv5DhaypwMov4piRJH99h670ojgduEwOoLIg2VmKvFFcKy
	 mL3Y1ioGLKsdCcmgo9V0Azfwwadh1rk9NDQMWo7r3F7RCCKhd/z+0G8ehc5yj+7C2Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqL2blXt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E1060A2627;
	Fri, 18 Dec 2026 12:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqL2blXt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FDFB1F000D9;
	Fri, 18 Dec 2026 12:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598771;
	bh=mhNAk4AR6XjgnU10fzhuASvI3eNu0/tz4BDbH0pTfI0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gqL2blXt+n3jB74j7rt9D6hMRNUnK0fLQBa9X8ja1IXI7rqMIcSKb5IV93AIAj+tE
	 4p5WyH3mlHedRjLuLUhFAAyAlPmvNt18SMt4YcclxBHumvBj0PMmP9I7Byn1PHOP8/
	 xFBHBIRImlhZHBZ4IY0jw8sLAY6vWXm0rlQ+YaydHEtzpg67Gf4VSGpkqpyxKR7Ral
	 zf5dDpbEQtLx8w2Fvc+tlp9Z7V7/xGC1WwqsRsUZyMi/nuAyymz/Hyrc5yznHyaMY+
	 xNl9l0iZh7hyBdXl5ijoAxuQfPAt48o5s6CPo8HGAF/IcjtH36UcCzFwzBZjNyH8AN
	 KnO+yhHLx5Yrw==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 13:58:40 +0100
Subject: [PATCH v11 11/11] nvme-auth: distinguish between generated and
 pre-provisioned keys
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
Message-Id: <20261218-dhchap-keyring-v4-v11-11-4f55c49de35a@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
In-Reply-To: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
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
 Martin Belanger <martin.nvme.dev@gmail.com>, 
 Martin Belanger <martin.belanger@dell.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797598718; l=25988;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=bLHRcBDzzFt3FI3dxBsny6coG5yoZtUP9rG6MvQB+Bw=;
 b=93miHJJJSsc0JqlWHuvYv2weyBF7CAxNiFvFbRH22CbjzuzY4qkjW7bdVHDuHOQmM103Hftp9
 PkZtVmJA8wVDdCl14QqpKngOiMsmCjSvbpXXbSVyC105PXYoNTfeaJs
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

To handle pre-provisioned keys add a flag 'generated' to distinguish
whether the keys have been auto-generated (and cannot be modified from
user-space) or pre-provisioned (which can be modified from userspace).
Pre-provisioned keys can be changed by updating the key contents
(ie calling 'keyctl update') independent on the nvme connections;
once that is done a re-authentication can be triggered by writing the
key serial of the key into 'kxchap_host_key' or 'kxchap_ctrl_key';
this will pick up the modified keys and start re-authentication.
Generated and pre-provisioned keys are mutually exclusive for the host
side. If a connection starts with pre-provisioned keys any updates via
the 'dhchap_secret' and 'dhchap_ctrl_secret' sysfs attributes are
disallowed, and writes to 'kxchap_host_key' and 'kxchap_ctrl_key' sysfs
attributes are allowed. If a connection starts with generated keys any
writes to the 'dhchap_secret' and 'dhchap_ctrl' sysfs attributes are
allowed, and writes to the 'kxchap_host_key' and 'kxchap_ctrl_key' sysfs
attributes are disallowed.
For the target side one can change between pre-provisioned and generated
keys, but be aware that generated keys are removed once a new key has
been generated and the last reference has been dropped. That doesn't
affect any currently running authentication (as it still holds a
reference), but any authentication starting after the change will be
using the new keys.

Suggested-by: Martin Belanger <martin.nvme.dev@gmail.com>
Tested-by: Martin Belanger <martin.belanger@dell.com>
Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 Documentation/ABI/stable/sysfs-nvme  |  21 +++--
 drivers/nvme/common/keytype-dhchap.c |  33 ++++++++
 drivers/nvme/host/auth.c             |   9 +++
 drivers/nvme/host/fabrics.c          |  70 +++++++++++++++--
 drivers/nvme/host/fabrics.h          |   6 ++
 drivers/nvme/host/nvme.h             |   2 +
 drivers/nvme/host/sysfs.c            | 144 +++++++++++++++++++++++++++++++----
 drivers/nvme/target/auth.c           |  30 ++++++--
 drivers/nvme/target/configfs.c       |  28 ++++---
 drivers/nvme/target/nvmet.h          |   2 +
 include/linux/nvme-keyring.h         |   5 ++
 11 files changed, 309 insertions(+), 41 deletions(-)

diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
index eb1cf2acf72f92ec65ada40ecea0fad0bc8b76a5..19a82866ce4a96b1fbd7a672de41933beb31ae86 100644
--- a/Documentation/ABI/stable/sysfs-nvme
+++ b/Documentation/ABI/stable/sysfs-nvme
@@ -174,8 +174,12 @@ Description:
 		dhchap_secret: Shows or sets the host DH-HMAC-CHAP secret
 		for this controller. Reading returns "none" if not set
 		or an error if the key holding the secret is invalid.
+		For pre-populated keys (ie keys which are specified via
+		kxchap_host_key) reading returns the key serial in
+		hexadecimal.
 		Writing must use the "DHHC-1:" key format and triggers
-		re-authentication.
+		re-authentication, and returns an error for pre-populated
+		keys.
 
 		dhchap_ctrl_secret: Shows or sets the controller
 		DH-HMAC-CHAP secret for bidirectional authentication.
@@ -192,13 +196,18 @@ Contact:	Hannes Reinecke <hare@suse.de>
 Description:
 		kxchap_host_key: Shows the key serial (in hexadecimal format)
 		of the key containing the DH-HMAC-CHAP secret for this controller.
-		Reading returns an empty string if not set or an error code
-		if the key is invalid.
+		Reading returns an empty string if not set or an error
+		if the key is invalid. Writing the key serial of
+		a pre-provisioned key triggers re-authentication with
+		the current key contents; this allows to rotate a
+		pre-provisioned key by updating the key contents.
+		Writing any other value (including the key serial of keys
+		set via dhchap_secret) returns an error.
 
 		kxchap_ctrl_key: Shows the key serial (in hexadecimal format)
-		of the key containing
-		the DH-HMAC-CHAP controller secret for bidirectional authentication.
-		Same format as dhchap_key.
+		of the key containing the DH-HMAC-CHAP controller secret for
+		bidirectional authentication.
+		Same format as kxchap_host_key.
 
 		Only available when CONFIG_NVME_HOST_AUTH is enabled and
 		for fabrics controllers.
diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/keytype-dhchap.c
index 7d8ae781f0fc673fd11028e8b90a20eab79375b7..ca018a21a8d8215be3adce22cf39df3ae5116cb8 100644
--- a/drivers/nvme/common/keytype-dhchap.c
+++ b/drivers/nvme/common/keytype-dhchap.c
@@ -292,6 +292,39 @@ struct key *nvme_dhchap_psk_create(const char *data, size_t data_len)
 }
 EXPORT_SYMBOL_GPL(nvme_dhchap_psk_create);
 
+/**
+ * nvme_dhchap_lookup_key - lookup a pre-provisioned DH-HMAC-CHAP key
+ * @key_id: key serial of the key
+ *
+ * Looks up the key with serial @key_id and checks whether it is
+ * a valid DH-HMAC-CHAP key.
+ *
+ * Returns the key with a reference held or an error pointer on failure.
+ */
+struct key *nvme_dhchap_lookup_key(key_serial_t key_id)
+{
+	key_ref_t keyref;
+	struct key *key;
+	int ret;
+
+	keyref = lookup_user_key(key_id, 0, KEY_NEED_SEARCH);
+	if (IS_ERR(keyref)) {
+		pr_debug("dhchap key %08x not found\n", key_id);
+		return ERR_CAST(keyref);
+	}
+	key = key_ref_to_ptr(keyref);
+	down_read(&key->sem);
+	ret = nvme_dhchap_validate_key(key);
+	up_read(&key->sem);
+	if (ret) {
+		pr_debug("dhchap key %08x invalid\n", key_id);
+		key_put(key);
+		return ERR_PTR(ret);
+	}
+	return key;
+}
+EXPORT_SYMBOL_GPL(nvme_dhchap_lookup_key);
+
 /**
  * nvme_dhchap_psk_hash - return the hmac number
  * @key: key to use
diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
index ba1408d951a13a38d5262009de7864c2d36c426e..643fa0a778baddafd9b888e47c42e2eb685ec198 100644
--- a/drivers/nvme/host/auth.c
+++ b/drivers/nvme/host/auth.c
@@ -1028,12 +1028,16 @@ static void nvme_auth_clear_key(struct nvme_ctrl *ctrl, bool is_ctrl)
 {
 	struct key *key;
 
+	if (!ctrl->opts)
+		return;
 	if (is_ctrl) {
 		key = ctrl->ctrl_key;
 		ctrl->ctrl_key = NULL;
+		ctrl->ctrl_key_generated = false;
 	} else {
 		key = ctrl->host_key;
 		ctrl->host_key = NULL;
+		ctrl->host_key_generated = false;
 	}
 	if (key) {
 		dev_dbg(ctrl->device, "%s: drop dhchap%s key %08x\n",
@@ -1050,6 +1054,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 {
 	struct nvme_dhchap_queue_context *chap;
 	struct key *host_key, *ctrl_key = NULL;
+	bool host_key_generated, ctrl_key_generated = false;
 	int i, ret;
 
 	mutex_init(&ctrl->dhchap_auth_mutex);
@@ -1072,6 +1077,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 			key_serial(ctrl->opts->dhchap_key));
 		return ret;
 	}
+	host_key_generated = ctrl->opts->dhchap_key_generated;
 
 	if (ctrl->opts->dhchap_ctrl_key) {
 		ctrl_key = key_get(ctrl->opts->dhchap_ctrl_key);
@@ -1085,6 +1091,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 				key_serial(ctrl->opts->dhchap_ctrl_key));
 			return ret;
 		}
+		ctrl_key_generated = ctrl->opts->dhchap_ctrl_key_generated;
 	}
 
 	pr_debug("%s: using dhchap host key %08x\n",
@@ -1092,6 +1099,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 	if (ctrl->host_key)
 		nvme_auth_clear_host_key(ctrl);
 	ctrl->host_key = host_key;
+	ctrl->host_key_generated = host_key_generated;
 
 	if (ctrl->ctrl_key)
 		nvme_auth_clear_ctrl_key(ctrl);
@@ -1099,6 +1107,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 		pr_debug("%s: using dhchap ctrl key %08x\n",
 			 __func__, key_serial(ctrl_key));
 		ctrl->ctrl_key = ctrl_key;
+		ctrl->ctrl_key_generated = ctrl_key_generated;
 	}
 
 	ctrl->dhchap_ctxs = kvzalloc_objs(*chap, ctrl_max_dhchaps(ctrl));
diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index e14c6b828fac316dc7342a3738a961ae3aa1b725..389940e84508feeddc4c51902314850e0a5ed631 100644
--- a/drivers/nvme/host/fabrics.c
+++ b/drivers/nvme/host/fabrics.c
@@ -741,6 +741,8 @@ static const match_table_t opt_tokens = {
 #ifdef CONFIG_NVME_HOST_AUTH
 	{ NVMF_OPT_DHCHAP_SECRET,	"dhchap_secret=%s"	},
 	{ NVMF_OPT_DHCHAP_CTRL_SECRET,	"dhchap_ctrl_secret=%s"	},
+	{ NVMF_OPT_KXCHAP_HOST_KEY,	"kxchap_host_key=%d"	},
+	{ NVMF_OPT_KXCHAP_CTRL_KEY,	"kxchap_ctrl_key=%d"	},
 #endif
 #ifdef CONFIG_NVME_TCP_TLS
 	{ NVMF_OPT_TLS,			"tls"			},
@@ -755,6 +757,7 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 	substring_t args[MAX_OPT_ARGS];
 	char *options, *o, *p;
 	char *host_secret = NULL, *ctrl_secret = NULL;
+	key_serial_t kxchap_host_key_id = 0, kxchap_ctrl_key_id = 0;
 	int token, ret = 0;
 	size_t nqnlen  = 0;
 	int ctrl_loss_tmo = NVMF_DEF_CTRL_LOSS_TMO, key_id;
@@ -777,7 +780,9 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 	opts->keyring = NULL;
 	opts->concat = false;
 	opts->dhchap_key = NULL;
+	opts->dhchap_key_generated = false;
 	opts->dhchap_ctrl_key = NULL;
+	opts->dhchap_ctrl_key_generated = false;
 
 	options = o = kstrdup(buf, GFP_KERNEL);
 	if (!options)
@@ -1072,6 +1077,20 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 			kfree_sensitive(ctrl_secret);
 			ctrl_secret = p;
 			break;
+		case NVMF_OPT_KXCHAP_HOST_KEY:
+			if (match_int(args, &kxchap_host_key_id) ||
+			    kxchap_host_key_id <= 0) {
+				ret = -EINVAL;
+				goto out;
+			}
+			break;
+		case NVMF_OPT_KXCHAP_CTRL_KEY:
+			if (match_int(args, &kxchap_ctrl_key_id) ||
+			    kxchap_ctrl_key_id <= 0) {
+				ret = -EINVAL;
+				goto out;
+			}
+			break;
 		case NVMF_OPT_TLS:
 			if (!IS_ENABLED(CONFIG_NVME_TCP_TLS)) {
 				pr_err("TLS is not supported\n");
@@ -1122,19 +1141,58 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 		goto out;
 	}
 
-	if (host_secret) {
+	if (kxchap_host_key_id > 0) {
+		if (host_secret) {
+			pr_warn("cannot specify both 'dhchap_secret' and 'kxchap_host_key'\n");
+			ret = -EINVAL;
+			goto out;
+		}
 #ifdef CONFIG_NVME_HOST_AUTH
+		key = nvme_dhchap_lookup_key(kxchap_host_key_id);
+		if (IS_ERR(key)) {
+			pr_err("invalid dhchap host key %08x\n",
+			       kxchap_host_key_id);
+			ret = PTR_ERR(key);
+			goto out;
+		}
+		pr_debug("using pre-populated host key %08x\n",
+			 key_serial(key));
+		opts->dhchap_key = key;
+		opts->dhchap_key_generated = false;
+	} else if (host_secret) {
 		key = nvme_dhchap_psk_create(host_secret, strlen(host_secret));
 		if (IS_ERR(key)) {
 			ret = PTR_ERR(key);
 			goto out;
 		}
-		pr_debug("using dhchap host key %08x\n", key_serial(key));
+		pr_debug("using generated host key %08x\n", key_serial(key));
 		opts->dhchap_key = key;
+		opts->dhchap_key_generated = true;
 #endif
 	}
-	if (ctrl_secret) {
+	if (kxchap_ctrl_key_id > 0) {
+		if (!opts->dhchap_key) {
+			ret = -EINVAL;
+			goto out;
+		}
+		if (ctrl_secret) {
+			pr_warn("cannot specify both 'dhchap_ctrl_secret' and 'kxchap_ctrl_key'\n");
+			ret = -EINVAL;
+			goto out;
+		}
 #ifdef CONFIG_NVME_HOST_AUTH
+		key = nvme_dhchap_lookup_key(kxchap_ctrl_key_id);
+		if (IS_ERR(key)) {
+			pr_err("invalid dhchap ctrl key %08x\n",
+			       kxchap_ctrl_key_id);
+			ret = PTR_ERR(key);
+			goto out;
+		}
+		pr_debug("using pre-populated ctrl key %08x\n",
+			 key_serial(key));
+		opts->dhchap_ctrl_key = key;
+		opts->dhchap_ctrl_key_generated = false;
+	} else if (ctrl_secret) {
 		if (!opts->dhchap_key) {
 			ret = -EINVAL;
 			goto out;
@@ -1144,8 +1202,9 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 			ret = PTR_ERR(key);
 			goto out;
 		}
-		pr_debug("using dhchap ctrl key %08x\n", key_serial(key));
+		pr_debug("using generated ctrl key %08x\n", key_serial(key));
 		opts->dhchap_ctrl_key = key;
+		opts->dhchap_ctrl_key_generated = true;
 #endif
 	}
 
@@ -1374,7 +1433,8 @@ EXPORT_SYMBOL_GPL(nvmf_free_options);
 				 NVMF_OPT_HOST_ID | NVMF_OPT_DUP_CONNECT |\
 				 NVMF_OPT_DISABLE_SQFLOW | NVMF_OPT_DISCOVERY |\
 				 NVMF_OPT_FAIL_FAST_TMO | NVMF_OPT_DHCHAP_SECRET |\
-				 NVMF_OPT_DHCHAP_CTRL_SECRET)
+				 NVMF_OPT_DHCHAP_CTRL_SECRET |\
+				 NVMF_OPT_KXCHAP_HOST_KEY | NVMF_OPT_KXCHAP_CTRL_KEY)
 
 static struct nvme_ctrl *
 nvmf_create_ctrl(struct device *dev, const char *buf)
diff --git a/drivers/nvme/host/fabrics.h b/drivers/nvme/host/fabrics.h
index 786f1b4819f076ac1f133070523be1780ec4d8b7..e3bd4176136480387ac59f215aa925bf52af16f7 100644
--- a/drivers/nvme/host/fabrics.h
+++ b/drivers/nvme/host/fabrics.h
@@ -67,6 +67,8 @@ enum {
 	NVMF_OPT_KEYRING	= 1 << 26,
 	NVMF_OPT_TLS_KEY	= 1 << 27,
 	NVMF_OPT_CONCAT		= 1 << 28,
+	NVMF_OPT_KXCHAP_HOST_KEY = 1 << 29,
+	NVMF_OPT_KXCHAP_CTRL_KEY = 1 << 30,
 };
 
 /**
@@ -99,6 +101,8 @@ enum {
  * @dhchap_key: DH-HMAC-CHAP pre-shared key
  * @dhchap_ctrl_key: DH-HMAC-CHAP controller pre-shared key for bi-directional
  *              authentication
+ * @dhchap_key_generated: True if the @dhchap_key has been auto-generated
+ * @dhchap_ctrl_key_generated: True if @dhchap_ctrl_key has been auto-generated
  * @keyring:    Keyring to use for key lookups
  * @tls_key:    TLS key for encrypted connections (TCP)
  * @tls:        Start TLS encrypted connections (TCP)
@@ -129,6 +133,8 @@ struct nvmf_ctrl_options {
 	struct nvmf_host	*host;
 	struct key		*dhchap_key;
 	struct key		*dhchap_ctrl_key;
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
index 313ddce5531545c0b9053a7816f66faf6a7f9a75..f7770d08314f0dc3a7d5f4688ab26fce3cb83237 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -833,11 +833,15 @@ static ssize_t dhchap_secret_show(struct device *dev,
 	down_read(&key->sem);
 	ret = nvme_dhchap_validate_key(key);
 	if (!ret) {
-		count = key->type->read(key, buf, PAGE_SIZE);
-		if (count > 0) {
-			buf[count] = '\n';
-			count++;
-		}
+		if (ctrl->host_key_generated) {
+			count = key->type->read(key, buf, PAGE_SIZE);
+			if (count > 0) {
+				buf[count] = '\n';
+				count++;
+			}
+		} else
+			count = sysfs_emit(buf, "0x%08x\n",
+					   key_serial(key));
 	}
 	up_read(&key->sem);
 	mutex_unlock(&ctrl->dhchap_auth_mutex);
@@ -854,7 +858,12 @@ static ssize_t dhchap_secret_store(struct device *dev,
 
 	if (!ctrl->opts->dhchap_key || !count)
 		return -EINVAL;
-
+	/* Pre-populated keys have to be changed via 'kxchap_host_key' */
+	if (!ctrl->opts->dhchap_key_generated) {
+		dev_warn(ctrl->device,
+			 "cannot change pre-populated host key\n");
+		return -EPERM;
+	}
 	len = strcspn(buf, "\n");
 	dhchap_secret = kzalloc(len + 1, GFP_KERNEL);
 	if (!dhchap_secret)
@@ -869,6 +878,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	mutex_lock(&ctrl->dhchap_auth_mutex);
 	old_key = ctrl->host_key;
 	ctrl->host_key = key;
+	ctrl->host_key_generated = true;
 	mutex_unlock(&ctrl->dhchap_auth_mutex);
 	kfree_sensitive(dhchap_secret);
 	/* Start re-authentication */
@@ -898,11 +908,14 @@ static ssize_t dhchap_ctrl_secret_show(struct device *dev,
 	down_read(&key->sem);
 	ret = nvme_dhchap_validate_key(key);
 	if (!ret) {
-		count = key->type->read(key, buf, PAGE_SIZE);
-		if (count > 0) {
-			buf[count] = '\n';
-			count++;
-		}
+		if (ctrl->ctrl_key_generated) {
+			count = key->type->read(key, buf, PAGE_SIZE);
+			if (count > 0) {
+				buf[count] = '\n';
+				count++;
+			}
+		} else
+			count = sysfs_emit(buf, "0x%08x\n", key_serial(key));
 	}
 	up_read(&key->sem);
 	mutex_unlock(&ctrl->dhchap_auth_mutex);
@@ -919,6 +932,12 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 
 	if (!ctrl->opts->dhchap_ctrl_key || !count)
 		return -EINVAL;
+	/* Pre-populated keys have to be changed via 'kxchap_ctrl_key' */
+	if (!ctrl->opts->dhchap_ctrl_key_generated) {
+		dev_warn(ctrl->device,
+			 "cannot change pre-populated ctrl key\n");
+		return -EPERM;
+	}
 
 	len = strcspn(buf, "\n");
 	dhchap_secret = kzalloc(len + 1, GFP_KERNEL);
@@ -934,6 +953,7 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	mutex_lock(&ctrl->dhchap_auth_mutex);
 	old_key = ctrl->ctrl_key;
 	ctrl->ctrl_key = key;
+	ctrl->ctrl_key_generated = true;
 	mutex_unlock(&ctrl->dhchap_auth_mutex);
 	kfree_sensitive(dhchap_secret);
 	/* Start re-authentication */
@@ -968,7 +988,56 @@ static ssize_t kxchap_host_key_show(struct device *dev,
 	mutex_unlock(&ctrl->dhchap_auth_mutex);
 	return ret < 0 ? ret : count;
 }
-static DEVICE_ATTR_ADMIN_RO(kxchap_host_key);
+
+static ssize_t kxchap_host_key_store(struct device *dev,
+		struct device_attribute *attr, const char *buf, size_t count)
+{
+	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
+	struct key *old_key;
+	key_serial_t key_id;
+	int ret;
+
+	if (!ctrl->opts->dhchap_key || !count)
+		return -EINVAL;
+
+	/* Generated keys have to be changed via 'dhchap_secret' */
+	if (ctrl->opts->dhchap_key_generated) {
+		dev_warn(ctrl->device,
+			 "cannot change generated host key\n");
+		return -EPERM;
+	}
+	ret = kstrtos32(buf, 0, &key_id);
+	if (ret)
+		return ret;
+	mutex_lock(&ctrl->dhchap_auth_mutex);
+	old_key = ctrl->host_key;
+	if (!old_key) {
+		ret = -ENOKEY;
+		goto out_unlock;
+	}
+	down_read(&old_key->sem);
+	if (key_serial(old_key) != key_id) {
+		dev_warn(ctrl->device, "cannot change pre-populated key %08x\n",
+			 key_id);
+		ret = -EBUSY;
+	} else {
+		ret = nvme_dhchap_validate_key(old_key);
+		if (ret)
+			dev_warn(ctrl->device, "host key %08x invalid\n",
+				 key_serial(old_key));
+	}
+	up_read(&old_key->sem);
+out_unlock:
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+	if (!ret) {
+		/* Start re-authentication */
+		dev_info(ctrl->device, "re-authenticating controller\n");
+		queue_work(nvme_wq, &ctrl->dhchap_auth_work);
+		flush_work(&ctrl->dhchap_auth_work);
+	}
+	return ret ? ret : count;
+}
+static DEVICE_ATTR_ADMIN_RW(kxchap_host_key);
 
 static ssize_t kxchap_ctrl_key_show(struct device *dev,
 		struct device_attribute *attr, char *buf)
@@ -992,7 +1061,56 @@ static ssize_t kxchap_ctrl_key_show(struct device *dev,
 	mutex_unlock(&ctrl->dhchap_auth_mutex);
 	return ret < 0 ? ret : count;
 }
-static DEVICE_ATTR_ADMIN_RO(kxchap_ctrl_key);
+
+static ssize_t kxchap_ctrl_key_store(struct device *dev,
+		struct device_attribute *attr, const char *buf, size_t count)
+{
+	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
+	struct key *old_key;
+	key_serial_t key_id;
+	int ret;
+
+	if (!ctrl->opts->dhchap_ctrl_key || !count)
+		return -EINVAL;
+	/* Generated keys have to be changed via 'dhchap_ctrl_secret' */
+	if (ctrl->opts->dhchap_ctrl_key_generated) {
+		dev_warn(ctrl->device,
+			 "cannot change generated ctrl key\n");
+		return -EPERM;
+	}
+
+	ret = kstrtos32(buf, 0, &key_id);
+	if (ret)
+		return ret;
+	mutex_lock(&ctrl->dhchap_auth_mutex);
+	old_key = ctrl->ctrl_key;
+	if (!old_key) {
+		ret = -ENOKEY;
+		goto out_unlock;
+	}
+	down_read(&old_key->sem);
+	if (key_serial(old_key) != key_id) {
+		dev_warn(ctrl->device, "cannot change pre-populated key %08x\n",
+			 key_id);
+		ret = -EBUSY;
+	} else {
+		ret = nvme_dhchap_validate_key(old_key);
+		if (ret)
+			dev_warn(ctrl->device, "ctrl key %08x invalid\n",
+				 key_serial(old_key));
+	}
+	up_read(&old_key->sem);
+out_unlock:
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+	if (!ret) {
+		/* Start re-authentication */
+		dev_info(ctrl->device, "re-authenticating controller\n");
+		queue_work(nvme_wq, &ctrl->dhchap_auth_work);
+		flush_work(&ctrl->dhchap_auth_work);
+	}
+	return ret ? ret : count;
+}
+static DEVICE_ATTR_ADMIN_RW(kxchap_ctrl_key);
 #endif
 
 static struct attribute *nvme_dev_attrs[] = {
diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index 02467180fabc1645de1f11812dd588771ea6503a..0b2aad63c8c97f5937513a193f4d12e9a8de7676 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -20,7 +20,7 @@
 #include "nvmet.h"
 
 static void nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
-				 struct key *new_key)
+				  struct key *new_key, bool new_generated)
 {
 	struct key *old_key = NULL;
 
@@ -31,6 +31,7 @@ static void nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
 				return;
 		}
 		host->dhchap_ctrl_key = key_get(new_key);
+		host->dhchap_ctrl_key_generated = new_generated;
 	} else {
 		if (host->dhchap_key) {
 			old_key = host->dhchap_key;
@@ -38,6 +39,7 @@ static void nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
 				return;
 		}
 		host->dhchap_key = key_get(new_key);
+		host->dhchap_key_generated = new_generated;
 	}
 	if (old_key) {
 		pr_debug("%s: drop %s key %08x\n", __func__,
@@ -48,30 +50,40 @@ static void nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
 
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
+	key_serial_t key_id;
+	bool generated;
 	struct key *key;
 	size_t len;
 
 	if (!secret || !strlen(secret)) {
 		down_write(&nvmet_config_sem);
-		nvmet_auth_update_key(host, set_ctrl, NULL);
+		nvmet_auth_update_key(host, set_ctrl, NULL,
+				      false);
 		up_write(&nvmet_config_sem);
 		return 0;
 	}
-	len = strcspn(secret, "\n");
-	key = nvme_dhchap_psk_create(secret, len);
+	if (!kstrtos32(secret, 0, &key_id) && key_id > 0) {
+		/* Pre-provisioned key */
+		key = nvme_dhchap_lookup_key(key_id);
+		generated = false;
+	} else {
+		len = strcspn(secret, "\n");
+		key = nvme_dhchap_psk_create(secret, len);
+		generated = true;
+	}
 	if (IS_ERR(key)) {
 		pr_debug("%s: invalid key specification\n", __func__);
 		return PTR_ERR(key);
 	}
 	down_write(&nvmet_config_sem);
-	nvmet_auth_update_key(host, set_ctrl, key);
+	nvmet_auth_update_key(host, set_ctrl, key, generated);
 	up_write(&nvmet_config_sem);
 	key_put(key);
 	return 0;
@@ -193,6 +205,10 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
 
 	if (!host->dhchap_key) {
 		pr_debug("No authentication provided\n");
+		key_put(ctrl->host_key);
+		ctrl->host_key = NULL;
+		key_put(ctrl->ctrl_key);
+		ctrl->ctrl_key = NULL;
 		goto out_unlock;
 	}
 	host_key = key_get(host->dhchap_key);
diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index dc99478f8c0d154dbef3b28e698dccd00c5f2b70..3137d701420eafa7a8a189244be730991e7fcda7 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -2248,11 +2248,15 @@ static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
 	down_read(&key->sem);
 	ret = nvme_dhchap_validate_key(key);
 	if (!ret) {
-		ret = key->type->read(key, page, PAGE_SIZE);
-		if (ret > 0) {
-			page[ret] = '\n';
-			ret++;
-		}
+		if (host->dhchap_key_generated) {
+			ret = key->type->read(key, page, PAGE_SIZE);
+			if (ret > 0) {
+				page[ret] = '\n';
+				ret++;
+			}
+		} else
+			ret = scnprintf(page, PAGE_SIZE,
+					"%d\n", key_serial(key));
 	}
 	up_read(&key->sem);
 	key_put(key);
@@ -2294,11 +2298,15 @@ static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
 	down_read(&key->sem);
 	ret = nvme_dhchap_validate_key(key);
 	if (!ret) {
-		ret = key->type->read(key, page, PAGE_SIZE);
-		if (ret > 0) {
-			page[ret] = '\n';
-			ret++;
-		}
+		if (host->dhchap_ctrl_key_generated) {
+			ret = key->type->read(key, page, PAGE_SIZE);
+			if (ret > 0) {
+				page[ret] = '\n';
+				ret++;
+			}
+		} else
+			ret = scnprintf(page, PAGE_SIZE,
+					"%d\n", key_serial(key));
 	}
 	up_read(&key->sem);
 	key_put(key);
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index 9ed125858cd574778c334f9c38f78c2819b4b9de..68f569a63940697e2896fa928d6f620ac1e7881a 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -400,7 +400,9 @@ static inline struct nvmet_subsys *namespaces_to_subsys(
 struct nvmet_host {
 	struct config_group	group;
 	struct key		*dhchap_key;
+	bool			dhchap_key_generated;
 	struct key		*dhchap_ctrl_key;
+	bool			dhchap_ctrl_key_generated;
 	u8			dhchap_hash_id;
 	u8			dhchap_dhgroup_id;
 };
diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
index 3f6a89cf56ea14f1f281694de4888f3009ebd980..457c63614fd5f2371d01470942ea7a3d8a442a31 100644
--- a/include/linux/nvme-keyring.h
+++ b/include/linux/nvme-keyring.h
@@ -29,6 +29,7 @@ static inline int nvme_tls_psk_validate_key(struct key *key)
 u8 nvme_dhchap_psk_hash(struct key *key);
 int nvme_dhchap_validate_key(struct key *key);
 struct key *nvme_dhchap_psk_create(const char *data, size_t data_len);
+struct key *nvme_dhchap_lookup_key(key_serial_t key_id);
 #else
 static inline u8 nvme_dhchap_psk_hash(struct key *key)
 {
@@ -43,6 +44,10 @@ static inline struct key *nvme_dhchap_psk_create(const char *data,
 {
 	return ERR_PTR(-EOPNOTSUPP);
 }
+static inline struct key *nvme_dhchap_lookup_key(key_serial_t key_id)
+{
+	return ERR_PTR(-ENOKEY);
+}
 #endif
 #if IS_ENABLED(CONFIG_NVME_KEYRING)
 

-- 
2.51.0

