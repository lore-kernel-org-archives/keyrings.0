Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732543;
	b=vKmztVFBNUI7JsDBK9m9qRuJT6zvIz2mYlVL8ss/Xjgw4VLZ9IfL7iE/F9cfTuph4zg3
	 +/z5ZdWgOjY1Y1tzXlMkyvSe3wBO4pIYpeeHCpFGRnvApGQxB2ijBD/BA2keP2b/2URgP
	 Lzhd+lJYgSq5IS7dGnBcydVYFGvKeLghpAO7yUoCrQgKDnKAt43hGRyYkhXKGiqEgGM+c
	 6+FilyZs3mFy5+McjNzJPPln+frNA0VYDf4Qc/8wHPzqwQO5nVOQub3auOaL/YHutAX/P
	 Pz9BrtZ/p3pG4tipoAZFB0Mqzy3C9DE367dsfzjjIg5fpPvL+NX7RjS93bFgWSNh4CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732543;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BX7yOKUw1yULvFO0F7wyzImgRiDe4/ZUSDbAFKsJZTc=;
	b=UdjLdYolCR7HpOKAzkmn/MuAhpgFseMMaMvo/UkG+ys0y6Ybv6B/FQxf7shEVGq7OEyI
	 BBCxeKwS/2c5Y8BdQjfv7LeBKE+XBXn8FWFVUVBmcYAk+SfqJCBzcc9IkXQg+T8dz996q
	 J+Onu5Q9sk9/nUHkM4ijKAkLTwe9PTlrNE5LKqo+2XfXxQdUPLlgXyvVorLKsNqXllg1C
	 ngVwx09mHJVa2ezzDMLU6sy0LD28ASoJ/R3qi2AurWLAKL8HaJo1rAtZr8MQ4tdgz8RQ8
	 6IuMdBiYYiZMe51wg76Csr7Fb+oEgN6j97b4AsGVSgdQV2MJvq0y/WOLos520GtZA4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lPM/+zjI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACAE606A32F;
	Tue,  8 Dec 2026 12:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPM/+zjI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AA851F00936;
	Tue,  8 Dec 2026 12:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732543;
	bh=BX7yOKUw1yULvFO0F7wyzImgRiDe4/ZUSDbAFKsJZTc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lPM/+zjIuw96sHJT3EBp4jIt5qkC/1kvkbHFO4pREDiWMfXVpC6NUISv3uGsQ2T+6
	 lldmjhx89uLJD2W3oxODmaF55a2pNr84bCNl3mhCOk3okyB0tk8978yX/hpNx/Z1Ca
	 mgcrcRggIjWVJFbcm4XsZqsiKXnjl+gfbxm1wUJe0TCITKQbDiNiuzjNcYzUTRV/sK
	 aU3n5uxylZMlZAmFwabywxq10JJgsVuV7Y7cjAXhK3TeERkNSHkR7zO7KaxFn7kY/r
	 BHXKWrqrmUAlIk3M+TivksZ5Kryis2wyDMCEzEgoMwjMKM1gMMCa+P5aOC2VYGWcSG
	 vh6LHoBYyjqOg==
From: Hannes Reinecke <hare@kernel.org>
Date: Tue, 08 Dec 2026 13:21:16 +0100
Subject: [PATCH v8 14/15] nvme-auth: allow to update pre-provisioned keys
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
Message-Id: <20261208-dhchap-keyring-v4-v8-14-78b559207d47@kernel.org>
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
 linux-hardening@vger.kernel.org, Hannes Reinecke <hare@kernel.org>, 
 Martin Belanger <martin.nvme.dev@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=5444;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=3pQ6Z+j7uqTPLshLPuxBU1LZG7pWxxN+K6M5L7rdutg=;
 b=DbsoNpkt+Wwe5jPEv5JlPZD6jt0hhgCT9PqQ/vTrz94ZImocTYWJfDqKtWB8K6/PvESBMmvAq
 1gN1UnBcX7aCvmVOd1zn2dI0vV6K26QLyXZmciABDqZjBmeQQ3aHJNw
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

As we're passing key serial ids between fabrics options and the
actual nvme controller structure we can implement key rotation by
allowing the key contents to be updated (ie calling 'keyctl update').
This results in the key serial to remain stable, and we just need
to do a re-authentication with the new key contents.
In order for this to work we need to disallow changing of
pre-provisioned keys from sysfs, and implement an .update callback
to the dhchap key type.

Suggested-by: Martin Belanger <martin.nvme.dev@gmail.com>
Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/host/sysfs.c | 106 ++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 88 insertions(+), 18 deletions(-)

diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 47e36e1f37c6e4ae9aae84d0b3ba2226ade39bc4..d27bcc75392a25ba3c110e511896418da74b3a12 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -854,6 +854,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	char *dhchap_secret;
 	bool generated = false;
 	size_t len;
+	int ret;
 
 	if (!ctrl->host_key || !count)
 		return -EINVAL;
@@ -873,16 +874,41 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	}
 	mutex_lock(&ctrl->dhchap_auth_mutex);
 	old_key = ctrl->host_key;
-	if (old_key && key_serial(old_key) == key_serial(key)) {
-		dev_warn(ctrl->device, "using existing key %08x\n",
-			 key_serial(old_key));
-		old_key = key;
-	} else {
-		if (ctrl->host_key_generated) {
-			dev_dbg(ctrl->device, "revoke host key %08x\n",
-				key_serial(old_key));
-			key_revoke(old_key);
+	if (old_key) {
+		/*
+		 * Pre-populated keys cannot be changed; key rotation
+		 * has to be done via 'keyctl update'.
+		 */
+		if (!ctrl->host_key_generated) {
+			if (key_serial(old_key) != key_serial(key)) {
+				dev_warn(ctrl->device, "cannot change pre-populated key %08x\n",
+					 key_serial(old_key));
+				mutex_unlock(&ctrl->dhchap_auth_mutex);
+				ret = -EPERM;
+				goto out_revoke;
+			}
+			old_key = key;
+		} else {
+			/*
+			 * And only revoke the key if it's not the configured
+			 * key, otherwise it might be used by other controller
+			 * instances (and will be revoked when freeing fabric
+			 * options anyway).
+			 */
+			if (key_serial(old_key) != ctrl->opts->dhchap_key) {
+				dev_dbg(ctrl->device, "revoke host key %08x\n",
+					key_serial(old_key));
+				key_revoke(old_key);
+			}
+		}
+		if (old_key == key) {
+			dev_warn(ctrl->device, "using existing key %08x\n",
+				 key_serial(old_key));
+			old_key = key;
+			key = NULL;
 		}
+	}
+	if (key) {
 		ctrl->host_key = key;
 		ctrl->host_key_generated = generated;
 	}
@@ -894,6 +920,15 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
 	flush_work(&ctrl->dhchap_auth_work);
 	return count;
+out_revoke:
+	if (generated) {
+		dev_dbg(ctrl->device, "revoke host key %08x\n",
+			key_serial(key));
+		key_revoke(key);
+	}
+	key_put(key);
+	kfree_sensitive(dhchap_secret);
+	return ret;
 }
 
 static DEVICE_ATTR_ADMIN_RW(dhchap_secret);
@@ -936,6 +971,7 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	char *dhchap_secret;
 	bool generated = false;
 	size_t len;
+	int ret;
 
 	if (!ctrl->ctrl_key || !count)
 		return -EINVAL;
@@ -954,16 +990,41 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	}
 	mutex_lock(&ctrl->dhchap_auth_mutex);
 	old_key = ctrl->ctrl_key;
-	if (old_key && key_serial(old_key) == key_serial(key)) {
-		dev_warn(ctrl->device, "using existing ctrl key %08x\n",
-			 key_serial(old_key));
-		old_key = key;
-	} else {
-		if (ctrl->ctrl_key_generated) {
-			dev_dbg(ctrl->device, "revoke ctrl key %08x\n",
-				key_serial(old_key));
-			key_revoke(old_key);
+	if (old_key) {
+		/*
+		 * Pre-populated keys cannot be changed; key rotation
+		 * has to be done via 'keyctl update'.
+		 */
+		if (!ctrl->ctrl_key_generated) {
+			if (key_serial(old_key) != key_serial(key)) {
+				dev_warn(ctrl->device, "cannot change pre-populated key %08x\n",
+					 key_serial(old_key));
+				mutex_unlock(&ctrl->dhchap_auth_mutex);
+				ret = -EPERM;
+				goto out_revoke;
+			}
+			old_key = key;
+		} else {
+			/*
+			 * And only revoke the key if it's not the configured
+			 * key, otherwise it might be used by other controller
+			 * instances (and will be revoked when freeing fabric
+			 * options anyway).
+			 */
+			if (key_serial(old_key) != ctrl->opts->dhchap_ctrl_key) {
+				dev_dbg(ctrl->device, "revoke ctrl key %08x\n",
+					key_serial(old_key));
+				key_revoke(old_key);
+			}
+		}
+		if (old_key == key) {
+			dev_warn(ctrl->device, "using existing key %08x\n",
+				 key_serial(old_key));
+			old_key = key;
+			key = NULL;
 		}
+	}
+	if (key) {
 		ctrl->ctrl_key = key;
 		ctrl->ctrl_key_generated = generated;
 	}
@@ -975,6 +1036,15 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
 	flush_work(&ctrl->dhchap_auth_work);
 	return count;
+out_revoke:
+	if (generated) {
+		dev_dbg(ctrl->device, "revoke host key %08x\n",
+			key_serial(key));
+		key_revoke(key);
+	}
+	key_put(key);
+	kfree_sensitive(dhchap_secret);
+	return ret;
 }
 
 static DEVICE_ATTR_ADMIN_RW(dhchap_ctrl_secret);

-- 
2.51.0

