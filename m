Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214699;
	b=sfxloGcMB8Aw8UZzWNYUNCFyogE643Psg+JcmsTBNTQ/Wl/x9ctreZU6hyVU2z1/GRGB
	 0pchyGJ4rEN+vffIvVHcZsVlgtP7jfADD9oHWSx2t1WGtdEYIzedbA3I3do6NniASfgY1
	 /tZJg6oesd81Z7TmdZ5wgo5VRRnQrSSumRQZAHvn7p99AoRfne2O+VyWGu6DQkCPa/r7v
	 TPQ3lwdGJXuFly6Fgdh7Vl//7YskJHrYg7iaIXweoO5cJQ56BxnL2PnYmwOhwPzwS6VQS
	 LL2wRfwlfNwBgKTNf9Aj+XBioMYRX3XNy9bS75loJBVQbg1rHh8PiVAywS/zSyqGSxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214699;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QeILpnxQNL6mQrWRbX/5O6suxmkJIKj3jtA7dDkWzoc=;
	b=PVCBxGRg06RsDTWdTYI1GAmLD8nyDrgv0n6TiGi6+1BgYUYPsfujZ09Woq9HZ0pUCt37
	 07KCGB74nQ9rMIrGwu5YqyBiZDZRmRhMTjgjngp4WShg60P08ULifPzwnxtawWz2eWjTs
	 OpFtUMGQV/dJJREAju0j/fuqq1VFt6NNyL6mndPqxHE8WvZay8iNBtcMfsMynog7loftl
	 +89fCd7Hio7b9GKM/TKRIkgEGwPIZuu2sF822k3RoIdez9uEKsgeIAdSL5j0F8IIvsG4d
	 6D3lKYyt8yqfqn3JRDMWJTNA8Nkh1wuJaCU1Qmom+k1mrkSHUl4/1ME8ZOrhg6q8aHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhPblRzK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6FB0C60A261F;
	Mon, 14 Dec 2026 02:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhPblRzK
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C7B441F00936;
	Mon, 14 Dec 2026 02:18:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214699;
	bh=QeILpnxQNL6mQrWRbX/5O6suxmkJIKj3jtA7dDkWzoc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UhPblRzKIRG6NrE6h2+E8HVfbDzLz0tVxRqz3hBal20nzE1bO0P+YtwhX6LbLSpqH
	 LY279IUuTyEvBpuApkPT0PeB3ULJSCqaO8r+Po5y8Piqx/hKcbmBhR0yvtqJ+QOgIo
	 F8I2CLraytyTk6Guo2M1Xg63jIQdBoNX4Ta2/FqZMp+tgC5FGfTvWnxMxWIg7yr82/
	 yaZ2sAL+YfKcvst/+demaoSDo6pM3oYFdYYsn5Qf7D38x/7/J3W+RfnFdylJ3iahpg
	 8RxJBbEMkX5PKGEvZ/yaYV4NYf3GLtxHP3pv6DX9xpzQMT63OWVSXxBjQoaO65GGIH
	 PkubCFMdbeznw==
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
Subject: [PATCH v2 28/32] KEYS: trusted: Make room for larger TPMKey policies
Date: Mon, 14 Dec 2026 04:14:15 +0200
Message-ID: <20261214021420.1799762-29-jarkko@kernel.org>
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

Eight SHA-512 PCR branches need 16 commands for the assertions and
restarts, plus a PolicyOR command with eight sized digests. The blob
and command limits cannot accommodate such a policy.

Allow 24 commands and increase the trusted key blob limit to 2048 bytes
when the TPM backend is enabled.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/keys/trusted-type.h               | 5 ++++-
 security/keys/trusted-keys/trusted_tpm2.c | 2 +-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/include/keys/trusted-type.h b/include/keys/trusted-type.h
index 13519b2967af..8ee57c9f2022 100644
--- a/include/keys/trusted-type.h
+++ b/include/keys/trusted-type.h
@@ -19,7 +19,10 @@
 
 #define MIN_KEY_SIZE			32
 #define MAX_KEY_SIZE			128
-#if IS_ENABLED(CONFIG_TRUSTED_KEYS_PKWM)
+#if IS_ENABLED(CONFIG_TRUSTED_KEYS_TPM)
+/* Allow for eight SHA-512 PolicyOR branches and their digest list. */
+#define MAX_BLOB_SIZE			2048
+#elif IS_ENABLED(CONFIG_TRUSTED_KEYS_PKWM)
 #define MAX_BLOB_SIZE			1152
 #else
 #define MAX_BLOB_SIZE                   512
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index ba667df6b11c..c5c565991582 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -97,7 +97,7 @@ static int tpm2_key_encode(struct trusted_key_payload *payload,
 	return work1 - payload->blob;
 }
 
-#define TPM2_MAX_POLICY_COMMANDS	8
+#define TPM2_MAX_POLICY_COMMANDS	24
 #define TPM2_MAX_POLICY_PCR_BANKS	16
 #define TPM2_MAX_POLICY_PCR_SELECT	4
 
-- 
2.47.3

