Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214628;
	b=PqnmDjk3UXGYNKb2znnQcVTxe7Q9mNWXc3YjOcFasurvxJaQek01k7A3OKgChe5d3/nx
	 WQlUj+vXDnKlELYE2Ga7cV2nnqRvaBdUXsJycZU1ikCf/t7ikbtYbR7zMcOVeOJE/USvT
	 OVYz+c40caXwBOtv1p5m5wf12cQLHZfN/Nhhm8bYG0cIbmqO83L8vTsz46DyjbiCih67r
	 V25BeVNDHJiZORhTNZmGyWlgW3StuSpixILNjXTBoHxQbO9NwKuFPKmUvpk0HXYb/whqS
	 789SPzI+QxKKS+Q5BXtElYwM5ksaXrNSD4N1ubqLOLUJWsPoRt6Tn7pfhkejRcdNiMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214628;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TP9wb6Uo2LockAuBOUG6kb8YunQqUHQUHmfFrqO/jRI=;
	b=cxv8CyBjVUIXyjOsGGrAGCZjycmObh7yzJep9olbw69ApY5lhQGsUous12m2S1KiYsC6
	 YQ4L6o1ZRtALiKkHM26GEXB7SjPYTEGcW4z2GbwJrg32+DcpD2rAuj6dak3FB9iQHcjgk
	 mI1FtBRBbf/bIYnfVE2XwAOyS57QGMJNuZcQs53arVaYj2+xrsDLW4XLke/ywGjBL1PKf
	 w8zS4J/TPQ7i0FfirEc686hlxxZDtGpBszoPZiAzqmhlNkRhaH/BlmHmvRLcN26SpcnU8
	 bUZsD0uJ83AiTL+jj8S+SCL02qlrbEktCz/8seLgydsZ2LLw78CYN/Cd7TqH0cSJUUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTHD3zYB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 05422606A32D;
	Mon, 14 Dec 2026 02:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTHD3zYB
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 193CF1F0156C;
	Mon, 14 Dec 2026 02:17:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214627;
	bh=TP9wb6Uo2LockAuBOUG6kb8YunQqUHQUHmfFrqO/jRI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BTHD3zYBa+lENGZQ5UU7fehIffRJS1SaBVC8TNxoyGXtM4TW/7fSUzS2qJQDclvM+
	 mdTCZ/tQC+x1x5yPxUzGuforOecg+TPp5B38kV2Ajbp2F0uSYurdATugSA19I8AnBM
	 S/wjVnaA6AAqjvX6rAAhKeksYltOW6Rj83uPsCRkcdwYguw3w2rSHfWaCMHMsY6eE6
	 t15nVqQuJoQav7nsrJPEoqpH9WHoTolxPAx3bC4vNkqfaaVFhbmtkRgpsoQoLE9+tA
	 fh2DpdN2Dlpg6EaC3eH7b5PdTu+UiPxmsV6Iwq65dcqznSxgCWOd7wXbQjDXvoSNPy
	 3h6DqfIfC0XaA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Jonathan McDowell <noodles@meta.com>,
	Justin Stitt <justinstitt@google.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: [PATCH v2 09/32] tpm2-sessions: Sequence offset updates in tpm2_read_public()
Date: Mon, 14 Dec 2026 04:13:56 +0200
Message-ID: <20261214021420.1799762-10-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214021420.1799762-1-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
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

tpm_buf_read_u16() advances the offset past the length field. Adding
its result to the same offset in one expression makes the result
sensitive to the order of evaluation. Read the size first, then skip
the public area.

Fixes: bda1cbf73c6e ("tpm2-sessions: Fix tpm2_read_public range checks")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm2-sessions.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 090ad64a0469..4d1e92a541b9 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -189,7 +189,8 @@ static int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 		return tpm_ret_to_err(rc);
 
 	/* Skip TPMT_PUBLIC: */
-	offset += tpm_buf_read_u16(buf, &offset);
+	rc = tpm_buf_read_u16(buf, &offset);
+	offset += rc;
 
 	/*
 	 * Ensure space for the length field of TPM2B_NAME and hashAlg field of
-- 
2.47.3

