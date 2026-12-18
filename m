Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598735;
	b=KvvCHR1PX0/AgrFEff5fxoeLlu6iy1T1hpCl9muAe+/6E4YzsVbypP0DapDw0HDc8w6Y
	 IsEIeMwXf3roIt4BsczCntjQNDEljRY6y/Shliql9UVKZ/IJEamog/pbv63kK3kLa0ASL
	 mhyPX3KjOCPn+NwmR0vypOc9UEABLnuI5m6ZlweClPexdZ4SiIZ9Mjkm1M9fzUcUt+Hpv
	 8kERWBc1hG1rV3K5pv9w7N6v4MHihcFyUug6KGrQSDXHlYQLErwTkUq8alGcspQRyZ1bN
	 4ae3NHysJ28j1DtIKElEIauheb/pZR9OhmH+6FfvpF6DKdbyHkHfDPCQfY0rGANugGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598735;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=R6MgunWMlYdzNHI6fDLpMqYalbnjnFv/BOtGU6TJY8Q=;
	b=3Xdif/dfOQyonjwdhbvu8uA57MDDS1abvCSJZrixKlPJ2qG08T27HialDNBobzyZI3Cc
	 7soTrHPoI1Y4KMN7fkxLYfwJfLle25uF59gs3LP8Aaancbn9d2O60XRZRubqpqtkYtenu
	 qn4dfT3BGuWLO/e+h0Lbbw/Ebeu8X8MJckbGf2F8JasM2eYrvOz+oPhwBhYslwC7sQMfK
	 pBaL2Tsmg9MBa2PYNryKPQrK7xLbPUUriesS3REozH9KQdbE3DPYlrG54kqfT0T/IM0ky
	 gnFqlgvTw5AI/M9Ln18RBK4ri1joTGLTFfRPq5jlrcmPPNkLRneLj37mSUkItdK0gAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uy4cwqsX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D22A4606A69F;
	Fri, 18 Dec 2026 12:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uy4cwqsX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E83981F000DB;
	Fri, 18 Dec 2026 12:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598735;
	bh=R6MgunWMlYdzNHI6fDLpMqYalbnjnFv/BOtGU6TJY8Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Uy4cwqsXWkcj+Jtv4FwnK2qqVfXYNNBMLYx/EalPGC6u/FvIwZ71zs4AGrORs2cQw
	 wwCr2nCTsghl8kTw0caqVzM8JBiju0WdI9/7KSC1FjqxOHkpuPb8cQupkNu4i0UL7k
	 GeKgQA4saOTyLQe73eEV0tbam7lHPvM7xZRWBWkUDzJGoknYjjYcxR+YdAb7CAEHDB
	 q4RMRuJD/k000WgvMEDwVFS/Uoack+LwTB2gVl4u8BA71RZ8teyuO6cnFxv/uzr3Bl
	 fFD0wT/AwMrknqERqgtYH9jTrEZd9e2QaRwIncho3WXnf7dthtb7ukTGpj++h55wAM
	 5KBzE7X5JiY/w==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 13:58:32 +0100
Subject: [PATCH v11 03/11] nvme-keyring: drop nvme_tls_psk_revoked()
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
Message-Id: <20261218-dhchap-keyring-v4-v11-3-4f55c49de35a@kernel.org>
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
 linux-hardening@vger.kernel.org, Hannes Reinecke <hare@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797598718; l=9480;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=jqFJuNlgpDiudN/4N1HSbUhAInxVXHVm1rj0ifqwqSE=;
 b=FUVxuVuWn2Vz4u3kGf8z3icxtns9EkBxFl6WTgexNomloaePfx2jtOnQ2O/Op4MBtUocNAa2J
 Fh1PoYN3xT9AqKNvPUoqQbH1+WITqr8WlJdSIKpX5M4BsoY4G1BAxiG
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

Replace nvme_tls_psk_revoked() with the built-in function key_validate()
and implement nvme_tls_psk_validate_key() to separate lookup from
validation of TLS PSK keys. With that the original nvme_tls_key_lookup()
function can be dropped, and callers should use key_lookup() followed by
nvme_tls_psk_validate_key(). It also adds a check to the correct key type
to nvme_tls_psk_validate_key(), so it also adds a new function
nvme_keyring_validate() to correctly validate a keyring.
It changes the return values of ->tls_err to carry the actual error
codes from key validation instead of the generic -ENOKEY.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/common/keyring.c | 61 +++++++++++++++++++++++++++----------------
 drivers/nvme/host/fabrics.c   | 47 ++++++++++++++++++++++++++++-----
 drivers/nvme/host/tcp.c       | 23 +++++++++++-----
 drivers/nvme/target/tcp.c     | 13 +++++++--
 include/linux/nvme-keyring.h  | 11 +++++---
 5 files changed, 114 insertions(+), 41 deletions(-)

diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
index 04dc2f6007f2576519d6c7eec112fc37137cbbd0..b546f7c91f239ef5cc5c45d265385258c526b36e 100644
--- a/drivers/nvme/common/keyring.c
+++ b/drivers/nvme/common/keyring.c
@@ -18,29 +18,6 @@ key_serial_t nvme_keyring_id(void)
 }
 EXPORT_SYMBOL_GPL(nvme_keyring_id);
 
-static bool nvme_tls_psk_revoked(struct key *psk)
-{
-	return test_bit(KEY_FLAG_REVOKED, &psk->flags) ||
-		test_bit(KEY_FLAG_INVALIDATED, &psk->flags);
-}
-
-struct key *nvme_tls_key_lookup(key_serial_t key_id)
-{
-	struct key *key = key_lookup(key_id);
-
-	if (IS_ERR(key)) {
-		pr_err("key id %08x not found\n", key_id);
-		return key;
-	}
-	if (nvme_tls_psk_revoked(key)) {
-		pr_err("key id %08x revoked\n", key_id);
-		key_put(key);
-		return ERR_PTR(-EKEYREVOKED);
-	}
-	return key;
-}
-EXPORT_SYMBOL_GPL(nvme_tls_key_lookup);
-
 static bool nvme_tls_psk_match(const struct key *key,
 			       const struct key_match_data *match_data)
 {
@@ -117,6 +94,28 @@ static struct key *nvme_tls_psk_lookup(struct key *keyring,
 	return key_ref_to_ptr(keyref);
 }
 
+int nvme_tls_psk_validate_key(struct key *key)
+{
+	int ret = -ENOKEY;
+
+	if (IS_ERR_OR_NULL(key))
+		return -ENOKEY;
+	down_read(&key->sem);
+	if (key_is_positive(key))
+		ret = key_validate(key);
+	/*
+	 * Map EKEYEXPIRED to ENOKEY so as not
+	 * to break TLS rekeying.
+	 */
+	if (ret == -EKEYEXPIRED)
+		ret = -ENOKEY;
+	if (!ret && key->type != &nvme_tls_psk_key_type)
+		ret = -EKEYREJECTED;
+	up_read(&key->sem);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(nvme_tls_psk_validate_key);
+
 /**
  * nvme_tls_psk_refresh - Refresh TLS PSK
  * @keyring: Keyring holding the TLS PSK
@@ -246,6 +245,22 @@ key_serial_t nvme_tls_psk_default(struct key *keyring,
 }
 EXPORT_SYMBOL_GPL(nvme_tls_psk_default);
 
+int nvme_keyring_validate(struct key *keyring)
+{
+	int ret = -ENOKEY;
+
+	if (IS_ERR_OR_NULL(keyring))
+		return -ENOKEY;
+	down_read(&keyring->sem);
+	if (key_is_positive(keyring))
+		ret = key_validate(keyring);
+	if (!ret && keyring->type != &key_type_keyring)
+		ret = -EKEYREJECTED;
+	up_read(&keyring->sem);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(nvme_keyring_validate);
+
 static int __init nvme_keyring_init(void)
 {
 	int err;
diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index 5ed91557f07065a284e664950a9c71d771614ec2..54c52043663d346e112c582f329dd7d221f86fe2 100644
--- a/drivers/nvme/host/fabrics.c
+++ b/drivers/nvme/host/fabrics.c
@@ -592,7 +592,9 @@ bool nvmf_should_reconnect(struct nvme_ctrl *ctrl, int status)
 	if (status > 0 && (status & NVME_STATUS_DNR))
 		return false;
 
-	if (status == -EKEYREJECTED || status == -ENOKEY)
+	if (status == -EKEYREJECTED ||
+	    status == -EKEYREVOKED ||
+	    status == -ENOKEY)
 		return false;
 
 	if (ctrl->opts->max_reconnects == -1 ||
@@ -657,20 +659,53 @@ static struct nvmf_transport_ops *nvmf_lookup_transport(
 	return NULL;
 }
 
+static struct key *nvmf_parse_keyring(int key_id)
+{
+	struct key *key;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_NVME_TCP_TLS)) {
+		pr_err("TLS is not supported\n");
+		return ERR_PTR(-EINVAL);
+	}
+
+	key = key_lookup(key_id);
+	if (IS_ERR(key)) {
+		pr_err("keyring id %08x not found\n", key_id);
+		return ERR_CAST(key);
+	}
+	ret = nvme_keyring_validate(key);
+	if (ret < 0) {
+		pr_err("keyring id %08x invalid\n", key_id);
+		key_put(key);
+		return ERR_PTR(ret);
+	}
+	pr_debug("Using keyring id %08x\n", key_serial(key));
+	return key;
+}
+
 static struct key *nvmf_parse_key(int key_id)
 {
 	struct key *key;
+	int ret;
 
 	if (!IS_ENABLED(CONFIG_NVME_TCP_TLS)) {
 		pr_err("TLS is not supported\n");
 		return ERR_PTR(-EINVAL);
 	}
 
-	key = nvme_tls_key_lookup(key_id);
-	if (IS_ERR(key))
+	key = key_lookup(key_id);
+	if (IS_ERR(key)) {
 		pr_err("key id %08x not found\n", key_id);
-	else
-		pr_debug("Using key id %08x\n", key_id);
+		return ERR_CAST(key);
+	}
+	ret = nvme_tls_psk_validate_key(key);
+	if (ret < 0) {
+		pr_err("key id %08x invalid\n", key_id);
+		key_put(key);
+		return ERR_PTR(ret);
+	}
+	pr_debug("Using key id %08x\n", key_serial(key));
 	return key;
 }
 
@@ -990,7 +1025,7 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 				ret = -EINVAL;
 				goto out;
 			}
-			key = nvmf_parse_key(key_id);
+			key = nvmf_parse_keyring(key_id);
 			if (IS_ERR(key)) {
 				ret = PTR_ERR(key);
 				goto out;
diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 62a594b8ab9bfa51a6f47b10ef2400839f9dd18e..55710558b4ea74da3a7ec7f96ccf83f30cfe2ca3 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -2028,6 +2028,7 @@ static void nvme_tcp_tls_done(void *data, int status, key_serial_t pskid)
 	struct nvme_tcp_ctrl *ctrl = queue->ctrl;
 	int qid = nvme_tcp_queue_id(queue);
 	struct key *tls_key;
+	int ret;
 
 	dev_dbg(ctrl->ctrl.device, "queue %d: TLS handshake done, key %x, status %d\n",
 		qid, pskid, status);
@@ -2037,18 +2038,26 @@ static void nvme_tcp_tls_done(void *data, int status, key_serial_t pskid)
 		goto out_complete;
 	}
 
-	tls_key = nvme_tls_key_lookup(pskid);
+	tls_key = key_lookup(pskid);
 	if (IS_ERR(tls_key)) {
-		dev_warn(ctrl->ctrl.device, "queue %d: Invalid key %x\n",
+		dev_warn(ctrl->ctrl.device, "queue %d: key %08x not found\n",
 			 qid, pskid);
 		queue->tls_err = -ENOKEY;
-	} else {
-		queue->tls_enabled = true;
-		if (qid == 0)
-			ctrl->ctrl.tls_pskid = key_serial(tls_key);
+		goto out_complete;
+	}
+	ret = nvme_tls_psk_validate_key(tls_key);
+	if (ret) {
 		key_put(tls_key);
-		queue->tls_err = 0;
+		dev_warn(ctrl->ctrl.device, "queue %d: key %08x invalid\n",
+			 qid, pskid);
+		queue->tls_err = ret;
+		goto out_complete;
 	}
+	queue->tls_enabled = true;
+	if (qid == 0)
+		ctrl->ctrl.tls_pskid = key_serial(tls_key);
+	key_put(tls_key);
+	queue->tls_err = 0;
 
 out_complete:
 	complete(&queue->tls_complete);
diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index 8a2e0e056131b3d0f1f1c91f3a5023d8c63880cd..4e3cfbbe8448eeff288abe42ad133cd679f3aa6a 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -1868,7 +1868,7 @@ static int nvmet_tcp_try_peek_pdu(struct nvmet_tcp_queue *queue)
 static int nvmet_tcp_tls_key_lookup(struct nvmet_tcp_queue *queue,
 				    key_serial_t peerid)
 {
-	struct key *tls_key = nvme_tls_key_lookup(peerid);
+	struct key *tls_key = key_lookup(peerid);
 	int status = 0;
 
 	if (IS_ERR(tls_key)) {
@@ -1877,7 +1877,16 @@ static int nvmet_tcp_tls_key_lookup(struct nvmet_tcp_queue *queue,
 		spin_lock_bh(&queue->state_lock);
 		queue->state = NVMET_TCP_Q_FAILED;
 		spin_unlock_bh(&queue->state_lock);
-		status = PTR_ERR(tls_key);
+		return PTR_ERR(tls_key);
+	}
+	status = nvme_tls_psk_validate_key(tls_key);
+	if (status) {
+		pr_warn("%s: queue %d invalid key %08x\n",
+			__func__, queue->idx, peerid);
+		spin_lock_bh(&queue->state_lock);
+		queue->state = NVMET_TCP_Q_FAILED;
+		spin_unlock_bh(&queue->state_lock);
+		key_put(tls_key);
 	} else {
 		pr_debug("%s: queue %d using TLS PSK %x\n",
 			 __func__, queue->idx, peerid);
diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
index ab8971afa9734a276d9197076b780321460dddc2..8032beccbe6fc703572a12cc8e00cd949715a3ec 100644
--- a/include/linux/nvme-keyring.h
+++ b/include/linux/nvme-keyring.h
@@ -17,7 +17,8 @@ key_serial_t nvme_tls_psk_default(struct key *keyring,
 		const char *hostnqn, const char *subnqn);
 
 key_serial_t nvme_keyring_id(void);
-struct key *nvme_tls_key_lookup(key_serial_t key_id);
+int nvme_tls_psk_validate_key(struct key *key);
+int nvme_keyring_validate(struct key *keyring);
 #else
 static inline struct key *nvme_tls_psk_refresh(struct key *keyring,
 		const char *hostnqn, char *subnqn, u8 hmac_id,
@@ -34,9 +35,13 @@ static inline key_serial_t nvme_keyring_id(void)
 {
 	return 0;
 }
-static inline struct key *nvme_tls_key_lookup(key_serial_t key_id)
+static inline int nvme_tls_psk_validate_key(struct key *key)
 {
-	return ERR_PTR(-ENOTSUPP);
+	return -EKEYREJECTED;
+}
+static inline int nvme_keyring_validate(struct key *keyring)
+{
+	return -EKEYREJECTED;
 }
 #endif /* !CONFIG_NVME_KEYRING */
 #endif /* _NVME_KEYRING_H */

-- 
2.51.0

