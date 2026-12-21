Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833710;
	b=sO1UZU/tesomqcrZsfx3F0pKHkcH6IcD3GdauQlSgIJQFln2ZRVbN8h6h4UlcRKABnLz
	 HUgYfZULg0D0ipBPdDFTKcSjUmKVBfKVM5UuACn+tlxG4wpcocnGppeHP+mbcSPHAcoMQ
	 HlUz3iMzMGQuibSDeoEwlyTFrUpwxE3ZsBG7+T8IuCIzeeviQQe9viY+cgJwnfQcc2iY1
	 5J7X/VszUPMvZ40IU5Lto3Dbrm7XK1QouWb5r+Iy3c6N/C4UfddI1+B4QnV7aOyrFkdBA
	 dXw0dPmoMY50VMxpJWZgB5YvFrUGxnmMfPuLHSFYJuWR2VS7U4FNjn2lCmlwYTnDSzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833710;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=T1OZU7MfM1iDGGZc1Yzr9uzUan7eW68diW7i1RyrFgs=;
	b=MaJm4re/eP3tLuFvl0m9O8BJY7jj6aiw00hXk9lSon6PTrWKK6SufpHRrYgMtRwr2TCS
	 3d4BNcvyYtD/RlWB6GXVp/5o2H4npsQBjHj5EnXMRLS4mM7etiM/1XSqLRmkHWfRsy/s7
	 t77GmKmIYDnfekHu22Th7vhmTsLHEdD8fW0WjzKYzhAw3PNZzjKkH8XtZnz89RFf4pp4z
	 um+Vxq0tZbrdykJJsl83N77iigZiEKoTXqi9H3Sj7vqpriIM8F9X86GmNNyDTIZouggM6
	 4ei2qgqIivb8Hl/aLkk4D+7HugIVyxekh1HMB/85TNZnu9RVloXnuMWS8oXQGhoesQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmwEmtcZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C1878606A31A;
	Mon, 21 Dec 2026 06:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmwEmtcZ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C2F4A1F000D9;
	Mon, 21 Dec 2026 06:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797833710;
	bh=T1OZU7MfM1iDGGZc1Yzr9uzUan7eW68diW7i1RyrFgs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CmwEmtcZ2EIF6uy0/wv21A8SsOgYg5GhrhN0wp5GARY5nrgPyVMFnLIE1K30f/S5Q
	 AolikUMaP2WpE98SxhwqS+EyoHG4bRWItESp9hvhmH50gC1dGOMou7Iw324wIFo7Ee
	 HtaOGZ8gm1u8mFlYaQENP17pfu8AqP9XosHQYfrSOdNIQT+x++Pv+5mLzhv9CH/pe+
	 JYwHtNRHni+iK81tq42Dsqh2HIy6+63wfJD1pzJ1zH5kvTupRGMocSS8aqZ9GMAH3n
	 3VxbBOBfnmcrEdLuLFZxxhsXQnbBCcyxmayZoGW0vdnjhRhEKijSIpW8PU91zPtbZF
	 CKNCPJP3QjcpQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	Arun Menon <armenon@redhat.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH 7/7] tpm: tpm_tis: Defer the relinquish settling period
Date: Mon, 21 Dec 2026 08:14:22 +0200
Message-ID: <20261221061422.2218551-8-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221061422.2218551-1-jarkko@kernel.org>
References: <20261221061422.2218551-1-jarkko@kernel.org>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

TPM_TIS_SETTLE_AFTER_RELINQUISH makes every locality release wait
for TPM_TIMEOUT, even if no command follows. Record the release time
and wait only for the remaining interval on the next request.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm_tis_core.c | 10 +++++++++-
 drivers/char/tpm/tpm_tis_core.h |  1 +
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/char/tpm/tpm_tis_core.c b/drivers/char/tpm/tpm_tis_core.c
index 1eeee9327be3..e0abe352e8f1 100644
--- a/drivers/char/tpm/tpm_tis_core.c
+++ b/drivers/char/tpm/tpm_tis_core.c
@@ -167,7 +167,7 @@ static int __tpm_tis_relinquish_locality(struct tpm_tis_data *priv, int l)
 	tpm_tis_write8(priv, TPM_ACCESS(l), TPM_ACCESS_ACTIVE_LOCALITY);
 
 	if (test_bit(TPM_TIS_SETTLE_AFTER_RELINQUISH, &priv->flags))
-		tpm_msleep(TPM_TIMEOUT);
+		priv->relinquish_time = ktime_get();
 
 	return 0;
 }
@@ -191,6 +191,14 @@ static int __tpm_tis_request_locality(struct tpm_chip *chip, int l)
 	unsigned long stop, timeout;
 	long rc;
 
+	if (priv->relinquish_time) {
+		s64 remaining = TPM_TIMEOUT * USEC_PER_MSEC;
+
+		remaining -= ktime_us_delta(ktime_get(), priv->relinquish_time);
+		if (remaining > TPM_TIMEOUT_RANGE_US)
+			usleep_range(remaining - TPM_TIMEOUT_RANGE_US, remaining);
+	}
+
 	if (check_locality(chip, l))
 		return l;
 
diff --git a/drivers/char/tpm/tpm_tis_core.h b/drivers/char/tpm/tpm_tis_core.h
index 741130056876..8612f4d85bf1 100644
--- a/drivers/char/tpm/tpm_tis_core.h
+++ b/drivers/char/tpm/tpm_tis_core.h
@@ -35,6 +35,7 @@ struct tpm_tis_data {
 	struct tpm_chip *chip;
 	u32 did_vid;
 	struct mutex locality_count_mutex;
+	ktime_t relinquish_time;
 	unsigned int locality_count;
 	int locality;
 	int irq;
-- 
2.47.3

