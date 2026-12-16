Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422669;
	b=rYDGle/gy7+b9Ao/Rq1lfbJDu8+KWl0ZqHEjuT/TUGVflcgUum4y7ZPpxsXj8j+BgNlt
	 GIyu5pIxCYbSyOxIxZjn4++MAwEdsGDjWTaK+RWZN9Vbw7wOB7MrC6U2dnojJzgbqsj8X
	 BF+1WmPhp0peo/YnszKlgvUUsznNeDQg4ObmgTvI5aRfvm4k6CGhA0o2GIE6aGDZDOZ9X
	 wYTS9T7d9X6x+fSfH7SalCCDtSrP1eFMVarU3HD/yh3UakGf+GiqvZvZ0JO1amSk4C4o8
	 z1uf4+Ok5Am9sr6vf8MqKItu2qk6/jwikWZ3EDu16gk00L7zg2IpUzirzaulAaVxtLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422669;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4UWtpjccsgDF5nZPg7XVACxWtHAviS5l0yHPa/54yHc=;
	b=aDs6wajCR+5yBQoMhJLWiLvuOuaoiEt8/mkYURIVoEMw44fPRezVmiSm1DLyrL2W20bR
	 Bv5YfaOaioC/yTWg8FtOxgX5Lti6SerY1UemBxp98JysPixEa9/8n7+WklVzOYA6qmirD
	 VUhqkk2T4wHF8D3rnLMt+PZtIFpt6gAK1Vj2E0TwqR2aC2dCwtkR18xXQwHBCc0vrBb5v
	 sg9gH7PFErkKo1abCR8TS65IkKwjuz0wAfubKAcXZGSBAYzQ2PgX86VcZcM6YXkjeoOrG
	 AraOAztYZhf31jPz+wzJ++KW4+KkmOfCS0omz5+S+ULJtlhBYV85ZGfaLzs/G0na+ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsqhUHu1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB55606A334;
	Wed, 16 Dec 2026 12:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsqhUHu1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A93B1F00936;
	Wed, 16 Dec 2026 12:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422669;
	bh=4UWtpjccsgDF5nZPg7XVACxWtHAviS5l0yHPa/54yHc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dsqhUHu1rmzIqfnRbPxDXwSdzJfAgFw5V6oLOBQXsk1NQl4oTbRouiBj/KXebajlQ
	 XUIcSh8/2/sm6ny/sGCXI4vE/8DOKI6YGlIMqnsiKqIwSpplZZ7HSv6gYz/afJSTlq
	 Lw4oYh+KZA/kp3RwepKaJLC6UROoh+s8+sYWXlVGF/B9kUDaC18xdhhD82fP3MXRfu
	 7ArFZ/d3bgxBGUSM8I11qlXLbcIQ8NhvLp6T2du3SqSDC7Q/AEgGtxzOZ094AJXPsS
	 Z0eoSASO0LSL1FiTODy/c+jJtzouBDT3ztasQwE25Ms6qyGn5ovIJonNJGaykqhH4H
	 i5hS+S9DplGeA==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 13:04:03 +0100
Subject: [PATCH v9 03/11] nvme-keyring: drop nvme_tls_psk_revoked()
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
Message-Id: <20261216-dhchap-keyring-v4-v9-3-6fa48550137d@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422652; l=7405;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=1oC9qy9M5tWXdj1yCuwZiZGEpvIOXVQ7ITqJaEGZ3oM=;
 b=Xjs4hiO6UgkdFyPhjd00eP/RMiGXTMSI+xraoQcXer4USrUEf5RHV+C5A0RrsU4W1IvoTKsGI
 5op5upqHm0sCsH7vA2/BbDjlz5BdW6PPWR0hY5KnbQ9rsifa6D9B7IN
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

Replace nvme_tls_psk_revoked() with the built-in function key_validate()
and implement nvme_tls_psk_validate_key() to separate lookup from
validation of TLS PSK keys. With that the original nvme_tls_key_lookup()
function can be dropped, and callers use key_lookup() followed by
nvme_tls_psk_validate_key().

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/common/keyring.c | 38 +++++++++++++++-----------------------
 drivers/nvme/host/fabrics.c   | 20 +++++++++++++++-----
 drivers/nvme/host/tcp.c       | 23 ++++++++++++++++-------
 drivers/nvme/target/tcp.c     | 13 +++++++++++--
 include/linux/nvme-keyring.h  |  6 +++---
 5 files changed, 60 insertions(+), 40 deletions(-)

diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
index f3b6fb60b312be8160135d497ada0c31bae2ef0d..4a176e5f91a9d7257475c3d16f037ad9a8c162ae 100644
--- a/drivers/nvme/common/keyring.c
+++ b/drivers/nvme/common/keyring.c
@@ -19,29 +19,6 @@ key_serial_t nvme_keyring_id(void)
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
@@ -118,6 +95,21 @@ static struct key *nvme_tls_psk_lookup(struct key *keyring,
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
diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index 5ed91557f07065a284e664950a9c71d771614ec2..54b934b9eb3b4e8727ae80ec63239e19cc786160 100644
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
@@ -660,17 +662,25 @@ static struct nvmf_transport_ops *nvmf_lookup_transport(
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
index ab8971afa9734a276d9197076b780321460dddc2..7064639b46969411c7b5fc9d1afec594d3adf31c 100644
--- a/include/linux/nvme-keyring.h
+++ b/include/linux/nvme-keyring.h
@@ -17,7 +17,7 @@ key_serial_t nvme_tls_psk_default(struct key *keyring,
 		const char *hostnqn, const char *subnqn);
 
 key_serial_t nvme_keyring_id(void);
-struct key *nvme_tls_key_lookup(key_serial_t key_id);
+int nvme_tls_psk_validate_key(struct key *key);
 #else
 static inline struct key *nvme_tls_psk_refresh(struct key *keyring,
 		const char *hostnqn, char *subnqn, u8 hmac_id,
@@ -34,9 +34,9 @@ static inline key_serial_t nvme_keyring_id(void)
 {
 	return 0;
 }
-static inline struct key *nvme_tls_key_lookup(key_serial_t key_id)
+static inline int nvme_tls_psk_validate_key(struct key *key)
 {
-	return ERR_PTR(-ENOTSUPP);
+	return -EKEYREJECTED;
 }
 #endif /* !CONFIG_NVME_KEYRING */
 #endif /* _NVME_KEYRING_H */

-- 
2.51.0

