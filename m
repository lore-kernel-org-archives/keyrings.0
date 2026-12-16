Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438953;
	b=cibsP/dLfp7msQ4RBKMPkBPMlCX+9JJLjP2aiyIiC3h8fOUpYcL4FeiJ7DMB6HArhDT9
	 s/yY6m6HtH/Ch11YoDsk2ZJ3NJep9k58kSOVnKPyzj3dDA1SN5xFNgajtb4a99N9jJu87
	 /cc/qc4au/dN+JyObio3I28jeY8UU5fH44i7IU3mZDjrXzd/ScalnT5JjuHOk8BFM/JP9
	 DatQ/Xa2cG/DUHXQzuTA5rjmuXzG2u/tq6QfcZfAMZByqV4j5Vhf7MhoLB5rFbLz+DTMr
	 qfGIg3b3KMg6aI/u/xcib+6AXx5k5Ks241srn8ie9eqOubRHiT605j+MJUvHWAHbpcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438953;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QmrDptGOCK9ZVYwWTt2lFF3hBXPE8uqtC8wGFzZ2Zu4=;
	b=4asQ3PNXelQ4jTG17xOadziBL1xM9m+C/ZrJEktDyNqGO8FNr0gBvniDLvyL76ZaQvhA
	 5H5Kh7rE8HEx9hXws6Sno1I7+90ILZRvyz9cP7VgwZssZrL6U5dX4YLTfaJO4QuUNjSAc
	 VckwbTCS3o6FDVC0r83Ckwt5gTM3lwJSO+J3pYIGrDYAIMKtdUQecok4c7m8JFPFmIBIK
	 YRFFksV4YM4hp0/9QyNlNu5XPdSKhM6fZdOIFpbMc11X/DpjOE7tm7yjbTwh1UTvOfli/
	 Y2w/jAm7B2TZ0ZzwtG2nLiVVbAsVzxpq4JGCekbRF3EhAWNJWY9SYOqLZTcLiDLDDNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7SzmAVi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A01A9606A321;
	Wed, 16 Dec 2026 16:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7SzmAVi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B7DA1F01562;
	Wed, 16 Dec 2026 16:35:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438953;
	bh=QmrDptGOCK9ZVYwWTt2lFF3hBXPE8uqtC8wGFzZ2Zu4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=M7SzmAVilHzgfmju+4IJEEERUEtCFZMwapORGCI31u45S+otKpD09AaTs+h+WkVoM
	 6j/tOoq8c6TasXZhHIYKUD6zutiyNMOk38TPFcAH+4C5WN0Mvuogc3QjctAnAnBe8z
	 89TuGPTQhuoDceBpLCL/RqwOl99yLSgc8WswOeLQIypcPw+3WygfxJhaX7MCEP6QUk
	 nxVD8kyH9R0BrAkGNwhpAAg+BJVK9z8IcJCnBCLCqgYWepXe8iDih4XvVjJ/UwKHTY
	 MVV7VZWHNc3IHTOs4kr1NqoowyR8Nwem1Lx4r0RhO2UW/hR2rbs3eIvSWw+hbdCdZ2
	 t4QzxUnH/UJvQ==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 17:35:06 +0100
Subject: [PATCH v10 11/11] nvme-auth: distinguish between generated and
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
Message-Id: <20261216-dhchap-keyring-v4-v10-11-2aa8028e00fa@kernel.org>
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
 linux-hardening@vger.kernel.org, Hannes Reinecke <hare@kernel.org>, 
 Martin Belanger <martin.nvme.dev@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797438901; l=28744;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=NN5WNUgj7ehq1FeiAmMEPk4wrcyNqk+v+qRYEE6uq28=;
 b=OEqu9umkfNWbAP59+zAvEnlAJ3ZYsI9dMlG7yDEqZR55X5rh6cR+383C0iR67/7IhL0I3nYv7
 GLw4a0IGTCHCoZVR1Ny5EnxXqq3rwPxLzv4OmFOHOBwesVgz4HmJKix
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

To handle pre-provisioned keys add a flag 'generated' to distinguish
whether the keys have been auto-generated (which should be invalidated
after use) or pre-provisioned (which should not be invalidated).
Pre-provisioned keys can only be changed by updating the key contents
(ie calling 'keyctl update'), so a re-authentication can be triggered
by writing the key serial of the key into 'kxchap_host_key' or
'kxchap_ctrl_key'; this will pick up the modified keys and start
re-authentication.
Generated and pre-provisioned keys are mutually exclusive for the host
side. If a connection starts with pre-provisioned keys any updates via
the 'dhchap_secret' and 'dhchap_ctrl_secret' sysfs attributes are
disallowed, and writes to 'kxchap_host_key' and 'kxchap_ctrl_key' sysfs
attributes are allowed. If a connection starts with generated keys any
writes to the 'dhchap_secret' and 'dhchap_ctrl' sysfs attributes are
allowed, and writes to the 'kxchap_host_key' and 'kxchap_ctrl_key' sysfs
attributes are disallowed.
For the target side one can change between pre-provisioned and generated
keys, but be aware that generated keys are invalidated once a new key has
been generated. That doesn't affect any currently running authentication,
but any authentication starting after the change will be using the new
keys.

Suggested-by: Martin Belanger <martin.nvme.dev@gmail.com>
Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 Documentation/ABI/stable/sysfs-nvme    |  10 ++-
 drivers/nvme/common/keytype-dhchap.c   |  33 +++++++
 drivers/nvme/host/auth.c               |  22 +++++
 drivers/nvme/host/fabrics.c            |  92 ++++++++++++++++++--
 drivers/nvme/host/fabrics.h            |   6 ++
 drivers/nvme/host/nvme.h               |   2 +
 drivers/nvme/host/sysfs.c              | 151 ++++++++++++++++++++++++++++++---
 drivers/nvme/target/auth.c             |  49 ++++++++---
 drivers/nvme/target/configfs.c         |  28 +++---
 drivers/nvme/target/fabrics-cmd-auth.c |   2 +
 drivers/nvme/target/nvmet.h            |   2 +
 include/linux/nvme-keyring.h           |   5 ++
 12 files changed, 360 insertions(+), 42 deletions(-)

diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
index 2602a4e32f9b997b23c4a629d745c4136b2c8239..e84822b70a0d725333b885619db12a51505a5c77 100644
--- a/Documentation/ABI/stable/sysfs-nvme
+++ b/Documentation/ABI/stable/sysfs-nvme
@@ -191,13 +191,17 @@ Contact:	Hannes Reinecke <hare@suse.de>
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
+		Writing is not permitted for generated keys.
 
 		kxchap_ctrl_key: Shows the key serial (in hexadecimal format)
 		of the key containing
 		the DH-HMAC-CHAP controller secret for bidirectional authentication.
-		Same format as dhchap_key.
+		Same format as kxchap_host_key.
 
 		Only available when CONFIG_NVME_HOST_AUTH is enabled and
 		for fabrics controllers.
diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/keytype-dhchap.c
index 2643f8eedfdc079e3b4e4d6997161f452863b191..a8afe63b8764552367a192366e087972d2e8cb05 100644
--- a/drivers/nvme/common/keytype-dhchap.c
+++ b/drivers/nvme/common/keytype-dhchap.c
@@ -286,6 +286,39 @@ int nvme_dhchap_validate_key(struct key *key)
 }
 EXPORT_SYMBOL_GPL(nvme_dhchap_validate_key);
 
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
index ba1408d951a13a38d5262009de7864c2d36c426e..9dda5efd8a31dcd1c54381f90b7216b8bc13da33 100644
--- a/drivers/nvme/host/auth.c
+++ b/drivers/nvme/host/auth.c
@@ -1027,15 +1027,32 @@ static void nvme_ctrl_auth_work(struct work_struct *work)
 static void nvme_auth_clear_key(struct nvme_ctrl *ctrl, bool is_ctrl)
 {
 	struct key *key;
+	key_serial_t key_id;
+	bool generated;
 
+	if (!ctrl->opts)
+		return;
 	if (is_ctrl) {
+		key_id = key_serial(ctrl->opts->dhchap_ctrl_key);
 		key = ctrl->ctrl_key;
 		ctrl->ctrl_key = NULL;
+		generated = ctrl->ctrl_key_generated;
+		ctrl->ctrl_key_generated = false;
 	} else {
+		key_id = key_serial(ctrl->opts->dhchap_key);
 		key = ctrl->host_key;
 		ctrl->host_key = NULL;
+		generated = ctrl->host_key_generated;
+		ctrl->host_key_generated = false;
 	}
 	if (key) {
+		if (generated && key_serial(key) != key_id) {
+			dev_dbg(ctrl->device,
+				"%s: invalidate dhchap%s key %08x\n",
+				__func__, is_ctrl ? " ctrl" : " host",
+				key_serial(key));
+			key_invalidate(key);
+		}
 		dev_dbg(ctrl->device, "%s: drop dhchap%s key %08x\n",
 			__func__, is_ctrl ? " ctrl" : " host",
 			key_serial(key));
@@ -1050,6 +1067,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 {
 	struct nvme_dhchap_queue_context *chap;
 	struct key *host_key, *ctrl_key = NULL;
+	bool host_key_generated, ctrl_key_generated = false;
 	int i, ret;
 
 	mutex_init(&ctrl->dhchap_auth_mutex);
@@ -1072,6 +1090,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 			key_serial(ctrl->opts->dhchap_key));
 		return ret;
 	}
+	host_key_generated = ctrl->opts->dhchap_key_generated;
 
 	if (ctrl->opts->dhchap_ctrl_key) {
 		ctrl_key = key_get(ctrl->opts->dhchap_ctrl_key);
@@ -1085,6 +1104,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 				key_serial(ctrl->opts->dhchap_ctrl_key));
 			return ret;
 		}
+		ctrl_key_generated = ctrl->opts->dhchap_ctrl_key_generated;
 	}
 
 	pr_debug("%s: using dhchap host key %08x\n",
@@ -1092,6 +1112,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 	if (ctrl->host_key)
 		nvme_auth_clear_host_key(ctrl);
 	ctrl->host_key = host_key;
+	ctrl->host_key_generated = host_key_generated;
 
 	if (ctrl->ctrl_key)
 		nvme_auth_clear_ctrl_key(ctrl);
@@ -1099,6 +1120,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
 		pr_debug("%s: using dhchap ctrl key %08x\n",
 			 __func__, key_serial(ctrl_key));
 		ctrl->ctrl_key = ctrl_key;
+		ctrl->ctrl_key_generated = ctrl_key_generated;
 	}
 
 	ctrl->dhchap_ctxs = kvzalloc_objs(*chap, ctrl_max_dhchaps(ctrl));
diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index e14c6b828fac316dc7342a3738a961ae3aa1b725..3b06b38f58c0988a91baad7a422ae28b6456abd0 100644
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
 
@@ -1353,9 +1412,27 @@ static int nvmf_check_allowed_opts(struct nvmf_ctrl_options *opts,
 
 void nvmf_free_options(struct nvmf_ctrl_options *opts)
 {
+	struct key *key;
+
 	nvmf_host_put(opts->host);
-	key_put(opts->dhchap_key);
-	key_put(opts->dhchap_ctrl_key);
+	if (opts->dhchap_key) {
+		key = opts->dhchap_key;
+		if (opts->dhchap_key_generated) {
+			pr_debug("invalidate dhchap host key %08x\n",
+				 key_serial(key));
+			key_invalidate(key);
+		}
+		key_put(key);
+	}
+	if (opts->dhchap_ctrl_key) {
+		key = opts->dhchap_ctrl_key;
+		if (opts->dhchap_ctrl_key_generated) {
+			pr_debug("invalidate dhchap ctrl key %08x\n",
+				 key_serial(key));
+			key_invalidate(key);
+		}
+		key_put(key);
+	}
 	key_put(opts->keyring);
 	key_put(opts->tls_key);
 	kfree(opts->transport);
@@ -1374,7 +1451,8 @@ EXPORT_SYMBOL_GPL(nvmf_free_options);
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
index d1f57f715be0adf208980b1500bab0b40e0b1ddd..1653afb07036e42729047e96ccfe4814ecf27bc9 100644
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
+			count = sysfs_emit(buf, "%08x\n",
+					   key_serial(key));
 	}
 	up_read(&key->sem);
 	mutex_unlock(&ctrl->dhchap_auth_mutex);
@@ -861,6 +865,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	if (!dhchap_secret)
 		return -ENOMEM;
 	memcpy(dhchap_secret, buf, len);
+	/* Only generated keys can be set via sysfs */
 	key = nvme_dhchap_psk_create(dhchap_secret, len);
 	if (IS_ERR(key)) {
 		kfree_sensitive(dhchap_secret);
@@ -868,6 +873,16 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	}
 	mutex_lock(&ctrl->dhchap_auth_mutex);
 	old_key = ctrl->host_key;
+	/* Pre-populated keys have to be changed via 'kxchap_key' */
+	if (!ctrl->host_key_generated) {
+		dev_warn(ctrl->device, "cannot change pre-populated host key %08x\n",
+			 key_serial(old_key));
+		key_invalidate(key);
+		key_put(key);
+		mutex_unlock(&ctrl->dhchap_auth_mutex);
+		kfree_sensitive(dhchap_secret);
+		return -EPERM;
+	}
 	if (old_key) {
 		/* invalidate old per-controller key */
 		if (key_serial(old_key) != key_serial(ctrl->opts->dhchap_key)) {
@@ -877,6 +892,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
 		}
 	}
 	ctrl->host_key = key;
+	ctrl->host_key_generated = true;
 	mutex_unlock(&ctrl->dhchap_auth_mutex);
 	kfree_sensitive(dhchap_secret);
 	/* Start re-authentication */
@@ -910,11 +926,14 @@ static ssize_t dhchap_ctrl_secret_show(struct device *dev,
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
+			count = sysfs_emit(buf, "%08x\n", key_serial(key));
 	}
 	up_read(&key->sem);
 	mutex_unlock(&ctrl->dhchap_auth_mutex);
@@ -938,6 +957,7 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	if (!dhchap_secret)
 		return -ENOMEM;
 	memcpy(dhchap_secret, buf, len);
+	/* Only generated keys can be set via sysfs */
 	key = nvme_dhchap_psk_create(dhchap_secret, len);
 	if (IS_ERR(key)) {
 		kfree_sensitive(dhchap_secret);
@@ -945,6 +965,16 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	}
 	mutex_lock(&ctrl->dhchap_auth_mutex);
 	old_key = ctrl->ctrl_key;
+	/* Pre-populated keys have to be changed via 'kxchap_key' */
+	if (!ctrl->ctrl_key_generated) {
+		dev_warn(ctrl->device, "cannot change pre-populated ctrl key %08x\n",
+			 key_serial(old_key));
+		key_invalidate(key);
+		key_put(key);
+		mutex_unlock(&ctrl->dhchap_auth_mutex);
+		kfree_sensitive(dhchap_secret);
+		return -EPERM;
+	}
 	if (old_key) {
 		/* invalidate old per-controller key */
 		if (key_serial(old_key) != key_serial(ctrl->opts->dhchap_ctrl_key)) {
@@ -954,6 +984,7 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 		}
 	}
 	ctrl->ctrl_key = key;
+	ctrl->ctrl_key_generated = true;
 	mutex_unlock(&ctrl->dhchap_auth_mutex);
 	kfree_sensitive(dhchap_secret);
 	/* Start re-authentication */
@@ -992,7 +1023,55 @@ static ssize_t kxchap_host_key_show(struct device *dev,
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
+	if (old_key && ctrl->host_key_generated) {
+		/* Cannot update / refresh generated key */
+		dev_warn(ctrl->device, "cannot change generated host key %08x\n",
+			 key_serial(old_key));
+		ret = -EPERM;
+	} else if (key_serial(old_key) != key_id) {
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
@@ -1016,7 +1095,55 @@ static ssize_t kxchap_ctrl_key_show(struct device *dev,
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
+	if (ctrl->ctrl_key_generated) {
+		/* Cannot update / refresh generated key */
+		dev_warn(ctrl->device, "cannot change generated ctrl key %08x\n",
+			 key_serial(old_key));
+		ret = -EPERM;
+	} else if (key_serial(old_key) != key_id) {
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
index 6339ac3731cede2acd6efd13787cddce5f301e08..e359e41a935636451d393067e37f504ac0340d4d 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -20,59 +20,82 @@
 #include "nvmet.h"
 
 static void nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
-				 struct key *new_key)
+				  struct key *new_key, bool new_generated)
 {
 	struct key *old_key = NULL;
+	bool old_generated = false;
 
 	if (set_ctrl) {
 		if (host->dhchap_ctrl_key) {
 			old_key = host->dhchap_ctrl_key;
+			old_generated = host->dhchap_ctrl_key_generated;
 			if (key_serial(old_key) == key_serial(new_key))
 				return;
 		}
 		host->dhchap_ctrl_key = key_get(new_key);
+		host->dhchap_ctrl_key_generated = new_generated;
 	} else {
 		if (host->dhchap_key) {
 			old_key = host->dhchap_key;
+			old_generated = host->dhchap_key_generated;
 			if (key_serial(old_key) == key_serial(new_key))
 				return;
 		}
 		host->dhchap_key = key_get(new_key);
+		host->dhchap_key_generated = new_generated;
 	}
 	if (old_key) {
-		pr_debug("%s: invalidated %s key %08x\n", __func__,
-			 set_ctrl ? "ctrl" : "host", key_serial(old_key));
-		key_invalidate(old_key);
+		/*
+		 * Generated keys are private to this host and can be
+		 * invalidated; pre-provisioned keys must not be modified,
+		 * we just drop our reference.
+		 */
+		if (old_generated) {
+			pr_debug("%s: invalidate %s key %08x\n", __func__,
+				 set_ctrl ? "ctrl" : "host",
+				 key_serial(old_key));
+			key_invalidate(old_key);
+		}
 		key_put(old_key);
 	}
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
@@ -194,6 +217,10 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
 
 	if (!host->dhchap_key) {
 		pr_debug("No authentication provided\n");
+		key_put(ctrl->host_key);
+		ctrl->host_key = NULL;
+		key_put(ctrl->ctrl_key);
+		ctrl->ctrl_key = NULL;
 		goto out_unlock;
 	}
 	host_key = key_get(host->dhchap_key);
@@ -252,6 +279,8 @@ void nvmet_auth_sq_free(struct nvmet_sq *sq)
 	kfree(sq->dhchap_skey);
 	sq->dhchap_skey = NULL;
 	sq->dhchap_skey_len = 0;
+	key_put(sq->ctrl->host_key);
+	key_put(sq->ctrl->ctrl_key);
 }
 
 void nvmet_auth_sq_destroy(struct nvmet_sq *sq)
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
diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 34c2e14d0bd92bbe7db6da3de542d7f286a87a9b..d865787b096fd50baa682473e7ccb7b2c0404780 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -41,6 +41,8 @@ void nvmet_auth_sq_init(struct nvmet_sq *sq)
 	sq->auth_expiry_active = false;
 	sq->authenticated = false;
 	sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_NEGOTIATE;
+	key_get(sq->ctrl->host_key);
+	key_get(sq->ctrl->ctrl_key);
 }
 
 static u8 nvmet_auth_negotiate(struct nvmet_req *req, void *d, u32 tl)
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
index 7d27a462db4a834be936468d305279372cea8aaf..927b39e93f1aa8b5bb269c083d297b6e572bd2f8 100644
--- a/include/linux/nvme-keyring.h
+++ b/include/linux/nvme-keyring.h
@@ -28,6 +28,7 @@ static inline int nvme_tls_psk_validate_key(struct key *key)
 #if IS_ENABLED(CONFIG_NVME_KEYTYPE_DHCHAP)
 u8 nvme_dhchap_psk_hash(struct key *key);
 int nvme_dhchap_validate_key(struct key *key);
+struct key *nvme_dhchap_lookup_key(key_serial_t key_id);
 #else
 static inline u8 nvme_dhchap_psk_hash(struct key *key)
 {
@@ -37,6 +38,10 @@ static inline int nvme_dhchap_validate_key(struct key *key)
 {
 	return -EKEYREJECTED;
 }
+static inline struct key *nvme_dhchap_lookup_key(key_serial_t key_id)
+{
+	return ERR_PTR(-ENOKEY);
+}
 #endif
 #if IS_ENABLED(CONFIG_NVME_KEYRING)
 

-- 
2.51.0

