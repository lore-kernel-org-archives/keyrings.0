Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214604;
	b=OPztWgj9GqkLYf5OqmjU5R4ZUOxEMKsikks5npZVQgWIcCPFMHm4ks15SonR9glH70U1
	 8vakCJbaG792vNnQTzFPDs5R2f+u29mQ6Gn6t+j03pdLZG9307XflxF3JVWEsdkGICdhR
	 WFUPir+L92gEyGQ0QdTEmSNN69dL1T+C+yINh40sjsuvz17mP6ojrkBbbl8+e/lY12ufQ
	 vm9UzFhvDWo8XekqUG7HJVMElhDhG5pFNEydx1qjthD+scoup8a6H1imnp2dejRRAFvN1
	 3d9lnOwI1KH+Nr4jegf8bPsZGU5T+3REcxkbsgeGIjM5OpUsltjVFI4e8cVUqTJ8+Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214604;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3zJKf7RQ2w87Q1olLkXETfYgeVm7/1SVBZ17Ce+hxq0=;
	b=D81pkPEECGYnhwYSxmSLccQdRTR1kzbW7pHUF9Sn5EcRVXLpVeZYRj8V/m2nUsUvPL+y
	 rsyoMkXDZqjOOSF9wfBokLmKSz9vog7OtQulTWLLV+eoPZlqS8PnyE2yA0j3mjIIM5yJM
	 VOPr4ORW1ZPC/1PmSqJ+zNGulkNlaqkIYkxrDViTXNrWlvHDFmKmwd7qeCISYBIxSqDXI
	 RyzYyXvvASFwFLxoP2troKGiRJER0PnUULXk83I6Qh2/IjQu0qyX2jvyff+CBWOBRwg9c
	 YCDI8RPdcRPI1OXnAZRvR1fpnqDqCgLyV5u+ki/FkIiHN8gi0HbITRrGdMmk6W0VM9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLgcUWcP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B685E606A329;
	Mon, 14 Dec 2026 02:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLgcUWcP
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 05F321F01563;
	Mon, 14 Dec 2026 02:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214604;
	bh=3zJKf7RQ2w87Q1olLkXETfYgeVm7/1SVBZ17Ce+hxq0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QLgcUWcPVSRac77m+9YZBKLl3iQlCFOHS82J9RJbZrr97nXw7KEO8kUImHjVrj2aG
	 fiyGWLFj8HTENmNeNcQob2OHs7Z8esOi6ztbjb+3A4BX2vptsoyfXIwiioCdz8Q3rE
	 +tMpW1kFkDUwvwDW3b/Tuy4g/Tl/zi7AUEFu4KPgDj3kVqXh4EzGVHg1RKdHY077fy
	 Lb5U7nrujYC+V4OJSpbjP44T3lmIDrNEmJncvTF8c40LE39vcZCUffRd/jJLmfP36L
	 NTDqv0sXb/KKCQ8hUezYBpvHou8imSAb0ulB6ozSEQE2x/NBzLg9pGdW9Y1a6NAIyQ
	 QMKy/hP/M6XPA==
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
Subject: [PATCH v2 03/32] MAINTAINERS: Add an entry for the TCG headers
Date: Mon, 14 Dec 2026 04:13:50 +0200
Message-ID: <20261214021420.1799762-4-jarkko@kernel.org>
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

The TCG algorithm identifiers and hash helpers are shared by the TPM
driver and trusted keys. List Jarkko Sakkinen and Jason Gunthorpe as
maintainers and keep the headers in the linux-tpmdd tree.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 MAINTAINERS | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 52185af925e2..2c05bea1d5c4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27377,6 +27377,15 @@ L:	linux-media@vger.kernel.org
 S:	Odd Fixes
 F:	drivers/media/dvb-frontends/tc90522*
 
+TCG ALGORITHM IDENTIFIERS AND HASH HELPERS
+M:	Jarkko Sakkinen <jarkko@kernel.org>
+M:	Jason Gunthorpe <jgg@ziepe.ca>
+L:	linux-integrity@vger.kernel.org
+S:	Maintained
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
+F:	include/linux/tcg.h
+F:	include/linux/tcg_hash.h
+
 TCP LOW PRIORITY MODULE
 M:	"Wong Hoi Sing, Edison" <hswong3i@gmail.com>
 M:	"Hung Hing Lun, Mike" <hlhung3i@gmail.com>
@@ -28397,8 +28406,6 @@ Q:	https://patchwork.kernel.org/project/linux-integrity/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
 F:	Documentation/devicetree/bindings/tpm/
 F:	drivers/char/tpm/
-F:	include/linux/tcg.h
-F:	include/linux/tcg_hash.h
 F:	include/linux/tpm*.h
 F:	include/uapi/linux/vtpm_proxy.h
 F:	tools/testing/selftests/tpm2/
-- 
2.47.3

