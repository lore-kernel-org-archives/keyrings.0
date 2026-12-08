Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732530;
	b=qWo+F5yEsv+YMUUBZmysr14NWPxbxMPIKsJioPuH91s6Vd44aZzJkocZ2L2/fZ90F3o6
	 PpoVxXsMkStMe4jgKWGX5s6Y0eGS61JUI3mmjGs6QVUcot0l0nl0LXTsX18J0KvfwNF9A
	 vc0anud47PXMARq/e3ar/Qltfwk+EhBgdLMe7lpy6tvR11/2Dka9GM5eN3mPLdy+omqLf
	 w0+3MjHfja35jvuXlVEi3gh9QBeXKAqeV5e0JPkCIQed8PlQqi4vBVRlPOEmtyv89O9XG
	 2PsPNMssh+rNvIiI/uWbsvL5C7H8bs7M4y9WRQo339UrnrwR0MDnieUboT8szQGffSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732530;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9QqXi/4aJ/VuedpT2NxhZp5IaNsj4GPfNQ3Vebica1U=;
	b=PYZdrutEtC+jIbo8rn6s/aGlD490ra8osp6Q0sdUiRypKJ7RjspGJ83XOBV1v7exP+ec
	 bsCyt8GCNqX5jORXxo5PIBkoFXgh7s8SJEVfxpkXJNzfwML7Ds2cWM9mP26LIgNaSUfhp
	 yjcEs9KdRg6HLIztASySU1O68h/0HPDwoazXALqcLadz2u+5fsonFrTTIctfo1L9O0+05
	 KNzEBew9zXP+3pW07+mAckC9uwbYbzUAUHHGEMvk83lpZP3Wbt/hRD4xsTMBGgmH2cVib
	 N0nPJzFw7SxmButosrByFlO18ULwtiSEeteQc9g+CNRkV/EAabbknPLXPrAUyTMiO0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZOLTrvB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A26606A31D;
	Tue,  8 Dec 2026 12:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZOLTrvB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 843161F00936;
	Tue,  8 Dec 2026 12:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732530;
	bh=9QqXi/4aJ/VuedpT2NxhZp5IaNsj4GPfNQ3Vebica1U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dZOLTrvB/Mx18mohOovsn6VDB8cW9/ke58L6FxlQDs+BmM29EfrXP/k1dSfsr/ifp
	 WvjZsxTKNKtrgTuMITvxoAQnBsn0xLWy0yzHCWBw73ky4yxU/g62+/eLn/BxMPSHZR
	 IbrQtJA+m5awP573Qi5n3hLuyHJSZ9AF6KhrWjhfXGp+l0Qtb3MrcST8SYsptgjdoS
	 xw2+L/d8B24ZcJtRwDMlwErVjLeN2+Ve3ajGbIE/rX+ke/ZDdT4B/0cJESg1lbo8qT
	 fVYcyXzm2yL+Gbw0KXlnUbKm/cByYFRNaTCsPy7YpnlBS3utA0zMxA4XaabwsIov3L
	 gVCt2qnRzh29w==
From: Hannes Reinecke <hare@kernel.org>
Date: Tue, 08 Dec 2026 13:21:13 +0100
Subject: [PATCH v8 11/15] nvme-auth: allow to specify the key by key serial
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
Message-Id: <20261208-dhchap-keyring-v4-v8-11-78b559207d47@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=1472;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=dtzcUaUIRIchiTUZybgg0znbNoFl5THxmmWzHiCVCKw=;
 b=gfaJHFXsjd+aP4NGEY1DDqoOJQohdxOrgNUJv7cbVmO6IGJHTTYmsql9kAyHFR1eYu0mA8AlH
 QLA8MhdABoGCRGwlHL6x3QZb+pZSDR2bAyHb99wNkwPBdU090bncCUw
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

Update nvme_auth_extract_key() to accept a key serial
number in addition to the existing input formats.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/common/auth.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
index 15e72fe8868af5698809cd6634a1f1f1da11ca2d..1760182e1d120812d35f5d477292b5035f0e2796 100644
--- a/drivers/nvme/common/auth.c
+++ b/drivers/nvme/common/auth.c
@@ -148,7 +148,7 @@ EXPORT_SYMBOL_GPL(nvme_auth_hmac_hash_len);
  * @generated: indicate whether a key has been generated
  *
  * Extracts or generates a key from @input.
- * @input can either be a key description or raw key data; in
+ * @input can be a key serial, a key description or raw key data; in
  * the latter case a key is generated from @input and
  * @generated is set to 'true'.
  *
@@ -158,7 +158,18 @@ struct key *nvme_auth_extract_key(const char *input, size_t input_len,
 				  bool *generated)
 {
 	struct key *key;
-
+	key_serial_t key_serial;
+
+	/* Check if @input is a key serial */
+	if (!kstrtos32(input, 0, &key_serial) && key_serial > 0) {
+		key = key_lookup(key_serial);
+		if (!IS_ERR(key)) {
+			if (!nvme_dhchap_validate_key(key)) {
+				*generated = false;
+				return key;
+			}
+		}
+	}
 	/* Check if @input is a key description */
 	key = nvme_dhchap_psk_lookup(input);
 	if (!IS_ERR(key)) {

-- 
2.51.0

