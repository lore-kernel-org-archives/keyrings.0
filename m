Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438919;
	b=Zb49qfX52pD42q/aQFYeflC65ZPKUmT626Vk5oimbh2mLzOq6GoMDBR+m8Q1+hdmbG4F
	 eLPkJTybHx+GTuwC2RoVdVtX5/CuG4ZwGCY5UAdzZmV5vLG1nQYK6lCtvMLB79v1pZY1j
	 5mwpz8Z5n9S4bUiD+/Ml4pjfrpynMvS85e0DAXGW0828iHqNwSjwhyEe5AIeu5DQGfIuj
	 Efybt78navQlJcTe/gSwPpDIKfxAS9bK58j7DN0XNbe7P1gn2EOfZxPrQbGYGmdsFgbmh
	 cnY/IpBqxmR+HpDaxs4kqP2wdols9uuXGK6U0wFZ9Xp3cJJLphbuM+gife9TDbcq2HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438919;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RAiQqbS6hW+RAQ/a74RRss1eyYlMOf9GxdZRuaFeRZw=;
	b=Y+npFufqxMXt26hEiVgeafQ9Yin4E1qjRSKbFKw6uELLWW6WqRFBBbrwli3AqtKfrIMW
	 goRSPPVY1ulP75qmwXENEn4sEAfLwhEgsDPjaUr2r+IKNduuGKwxbDeIKfNU5Zrw938/m
	 mY9RuHf4/XeTqljulQO/l7mHhuYdqd5M4N1bGREDx+pzRBxBR/LLvsC5zFMffnaiuu0LW
	 wD7JvlLv7smqHMqM4NlRRIV2J+9/AK5iPuFJFatotToLcwzWSxiI/mrtg/Z1rUg+TvY2E
	 fG+O75nnlbjMJRTRYCrBVGCZxXDnNq/15hE/xKjTQFvHFJ1SLVKP0Gud61kIJh7A6rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QwVBMQZf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39819606A32D;
	Wed, 16 Dec 2026 16:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QwVBMQZf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 338191F01567;
	Wed, 16 Dec 2026 16:35:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438919;
	bh=RAiQqbS6hW+RAQ/a74RRss1eyYlMOf9GxdZRuaFeRZw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QwVBMQZfFLCyLfJ0qmX7FDHKdGZhHbHBuuWnNVDtVz/INxvDFc725bJaxEtsoPKSq
	 xJ/PvV5khcghhan1n+fOsEnmJq0kw2ie0UOpQUPisywiVOk1CCbHaLQZUTAzRsOJsh
	 rhZUVNK7aw1DVNkoz82d+Vck3hdpcOEjKjnBpN4CdJszxu6v8WIrNQzlNNSao4lUaQ
	 cibfPRmk/8KC5I8TlDEz6YSkLZKgcKHwmtBX90C4mmHzpalsPQFtkrsSG1N8J1rc0g
	 9T63UrzXn/95buvy/JC2+K4rcdYclllUiLCmQ4xhUpWsLVbN+RiGy76nFf1mtmrEWS
	 nfSYOHkS/fCCw==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 17:34:58 +0100
Subject: [PATCH v10 03/11] nvme-keyring: drop nvme_tls_psk_revoked()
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
Message-Id: <20261216-dhchap-keyring-v4-v10-3-2aa8028e00fa@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797438901; l=9221;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=TIXZAdiHC7YLTCJ/5AtWNIzkqdM1HP+Y3KyWvums/dc=;
 b=i2Y8/BdnUdgfQn37DFhLUD7XQer8LkP4c/cPjWoiUSOiW+bCWVpYyjIipQJtl3BgioaBACaJP
 qe4XCzlZpP9B5qxdHcXotRAswfTsRL9+MtHmzdigTXkR93+F1HoJ45p
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

Replace nvme_tls_psk_revoked() with the built-in function key_validate()
and implement nvme_tls_psk_validate_key() to separate lookup from
validation of TLS PSK keys. With that the original nvme_tls_key_lookup()
function can be dropped, and callers should key_lookup() followed by
nvme_tls_psk_validate_key().
It changes the return values of ->tls_err to carry the actual error
codes from key validation instead of the generic -ENOKEY.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/common/keyring.c | 59 ++++++++++++++++++++++++++-----------------
 drivers/nvme/host/fabrics.c   | 47 +++++++++++++++++++++++++++++-----
 drivers/nvme/host/tcp.c       | 23 ++++++++++++-----
 drivers/nvme/target/tcp.c     | 13 ++++++++--
 include/linux/nvme-keyring.h  | 11 +++++---
 5 files changed, 112 insertions(+), 41 deletions(-)

diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
index 04dc2f6007f2576519d6c7eec112fc37137cbbd0..cd86cb74d1aad8338c3729c6c4a32addceeb8bfa 100644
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
@@ -117,6 +94,27 @@ static struct key *nvme_tls_psk_lookup(struct key *keyring,
 	return key_ref_to_ptr(keyref);
 }
 
+int nvme_tls_psk_validate_key(struct key *key)
+{
+	int ret;
+
+	if (IS_ERR_OR_NULL(key))
+		return -ENOKEY;
+	down_read(&key->sem);
+	ret = key_validate(key);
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
@@ -246,6 +244,21 @@ key_serial_t nvme_tls_psk_default(struct key *keyring,
 }
 EXPORT_SYMBOL_GPL(nvme_tls_psk_default);
 
+int nvme_keyring_validate(struct key *keyring)
+{
+	int ret;
+
+	if (IS_ERR_OR_NULL(keyring))
+		return -ENOKEY;
+	down_read(&keyring->sem);
+	ret = key_validate(keyring);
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
index ab8971afa9734a276d9197076b780321460dddc2..5db12c4de1b0763da7e4590c5f9a4c79190a700f 100644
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
+static int nvme_keyring_validate(struct key *keyring)
+{
+	return -EKEYREJECTED;
 }
 #endif /* !CONFIG_NVME_KEYRING */
 #endif /* _NVME_KEYRING_H */

-- 
2.51.0

