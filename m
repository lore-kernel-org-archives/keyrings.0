Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732547;
	b=syn51FdFuY4e2s0n9bazAZtkWat2ypmwWXAkbkH9rE6yajWNRHS5wx6IY3ILOZesgKB8
	 YDmUk9ilSM64rQ0eKgjeOB/awr0sdt/KSeiWKmE+BffPVcJURxcmz0yqbinsj4xV6jJzn
	 IVMCWQRWfqe1sgkclTJP3v3xP0a+KpshTrg7TroQwREBsMlauyRs8wva1zYH3mZho7dD9
	 CtoP4/E10KBB9eoF58qX0G+k+VpI0JBnhKahHYLrnteORg+mxCvKERPQfKaHilf8ajW5W
	 Kz64BSIH6PIrAAxuOcxn4/yJdBEPJjy5lRo2ybgNRwMUPoUHrtc4/Hx+nzCrhbU+oYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732547;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Bx/EzmtC/MiOhBmvLUWwpdFLirFtsngcsleHCB+RFb8=;
	b=JXG1/dWMyFoZNjEd0s64N3pOLdq3+GIdhodwxoDFMyIePRc5ClgioUQtr69b73jdYjLS
	 bPZI1Q+JTFFYWBfi1OcZPwUY/r90nw897YwhPief0QB/BOZC0zmM5XNAnKUNI2vPMEB6b
	 nsXQwKA+lSdfwy2c2+6B9zKLlESlUlDpmOKG7O/u7lKL8W4aeiCy+bbkxt5Evu1DT18Qy
	 sofdA3/H+YXvfID5gQ5b26AJgIZE7C29kS7xLmSnwE5Yu3bE9vYPdoguKTC0/oUwdxPiD
	 EDqfbQwFh4Y+n2cM/rkwDsViYdNGJfPs4fKbWlBCjgTqHnxkkmTz9b69m9/F1RkiWwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SY74rJlD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7EE606A33B;
	Tue,  8 Dec 2026 12:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SY74rJlD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C93511F0092B;
	Tue,  8 Dec 2026 12:22:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732547;
	bh=Bx/EzmtC/MiOhBmvLUWwpdFLirFtsngcsleHCB+RFb8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SY74rJlDAaZFmTOT6jPl5B9GIDh3XffP9NFs6fcN2ElndMEW3b5mMsiT78s4m13H5
	 tYOzNKrxn9cyXpHHYGQFkEwqStApZnOElgbOwJfbWN83L9jhM2Ec56G5gQp4r+HaKa
	 IATWgHeRBAjoz1Ydjbch4wX328SgsF+S3ywAGmftEceYRwkLJF9h3PtDEQkBHWTker
	 EVhw6V3TC+oDZONX+TpsE2Jlh2Tpb3K70julCr53jg2AU/yLNgsye0Ts0Y09m0WJNe
	 0OyFzmLUdl27qyIlNsjZBYHdYV22T50eJyluw1TPjohkeDuR0bOYwU9h98Nj+7/t6x
	 szJtFvLW1sTmw==
From: Hannes Reinecke <hare@kernel.org>
Date: Tue, 08 Dec 2026 13:21:17 +0100
Subject: [PATCH v8 15/15] nvmet-auth: do not allow to change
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
Message-Id: <20261208-dhchap-keyring-v4-v8-15-78b559207d47@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=2781;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=WX530d43eVWH/mKSl4yi4+0bnzXvf2pABSCUzYVGSw4=;
 b=It0kBisz6Sa2UPZC5QCuCaN5qWDLxZQDqjWBUJcv2ejYU9/ohSV6622cjab2syF/T6o6t5JxS
 J8jNdfRgprDDeDZSS5A5t+v4RlCDXvFcKloLJ5UrU/8LC7C5kBOMdhp
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

Pre-provisioned keys can only be changed by updating the keys, the
keys themselves cannot be rotated or removed while in use. So disallow
key rotation when the original keys are pre-provisioned.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/target/auth.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index 3ee2b887d4dd3b6bf55deda9d1c2bbc6c8bc9577..2a8dcb199aca618142f2c73064d6c6a506016f26 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -20,7 +20,7 @@
 #include "nvmet.h"
 
 static int nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
-				 struct key *new_key, bool new_generated)
+				 struct key *new_key, bool new_generated, bool force)
 {
 	key_serial_t old_key_id = 0, new_key_id = key_serial(new_key);
 	struct key *key = NULL;
@@ -28,6 +28,8 @@ static int nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
 
 	if (set_ctrl) {
 		if (host->dhchap_ctrl_key) {
+			if (!host->dhchap_ctrl_key_generated && !force)
+				return -EPERM;
 			if (host->dhchap_ctrl_key == new_key_id) {
 				if (new_key && new_generated)
 					key_revoke(new_key);
@@ -41,6 +43,8 @@ static int nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
 		host->dhchap_ctrl_key_generated = new_generated;
 	} else {
 		if (host->dhchap_key) {
+			if (!host->dhchap_key_generated && !force)
+				return -EPERM;
 			if (host->dhchap_key == new_key_id) {
 				if (new_key && new_generated)
 					key_revoke(new_key);
@@ -73,8 +77,8 @@ static int nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
 
 void nvmet_auth_clear_key(struct nvmet_host *host)
 {
-	nvmet_auth_update_key(host, false, NULL, false);
-	nvmet_auth_update_key(host, true, NULL, false);
+	nvmet_auth_update_key(host, false, NULL, false, true);
+	nvmet_auth_update_key(host, true, NULL, false, true);
 }
 
 int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
@@ -87,7 +91,8 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 
 	if (!secret || !strlen(secret)) {
 		down_write(&nvmet_config_sem);
-		ret = nvmet_auth_update_key(host, set_ctrl, NULL, false);
+		ret = nvmet_auth_update_key(host, set_ctrl, NULL,
+					    false, false);
 		up_write(&nvmet_config_sem);
 		return ret;
 	}
@@ -98,7 +103,7 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 		return PTR_ERR(key);
 	}
 	down_write(&nvmet_config_sem);
-	ret = nvmet_auth_update_key(host, set_ctrl, key, generated);
+	ret = nvmet_auth_update_key(host, set_ctrl, key, generated, false);
 	up_write(&nvmet_config_sem);
 	key_put(key);
 	return ret;

-- 
2.51.0

