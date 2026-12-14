Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214713;
	b=gQ4nf+4abh30YJckcKqlcOpujKiDCH4fGqwOCeS71Jov0mqyyZFjRWJtvDU79FIefUA5
	 XmNVa5oiB2daFuGn1niXuBMkkjeu0KJdNgcHyPVD618b8kzSUV7e2nExK+e4hzJzxqmhJ
	 3NDR2nV4uiMHqOVzVjHRHI/dLLcRHbFO+9/P2IdXk9NS26hraqinrZCCKsmhnBIYqNW0L
	 NZKPZ+gLGcSdkoJnNs8OT56xH4nK6cNwZ50nTTQ/VM2Navvc/LTOGvMnqxjerXIyVwNLB
	 165ROAYaBn25df2N38hf+usM2Nme3enXlBjQR0YKPcHPJBAAbFFw49xCNP6xDSsc+pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214713;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XrFfyEq2qJid7H14nP55HhZNN4CNV1NogXJjZ3yn1PQ=;
	b=cniv90pJNaA6/fsCiSH/7tTen6V5IG1VyxrRwyKPnOxtgW4HvrNEQtC1AIVQ+uPkKw1w
	 +t7lXFkBIIzaidMiJXRbU05O/2wi5W9oaXjgf5ybimS/aCM5TpHPRTq8ybWV/brPZFYyQ
	 QHWJ8AiyjKtx1oeHJHDWtGerEfWceI7eYXQQqjCF3U38YbO+p0mNOyAWH07ztk7IKut20
	 xqk6CCSBNwPSWpBHXzcDPOLxEWcTl1fybfQhl3WgFL4L8luzivVxbcgs/GAz/GUDpGEbi
	 DNzvUculZCmvZIDEKzGBieo+FmaCm1oW6OPULO0W6z3ih40lxqCsk0trZ2s8uaPj8Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MPF+M/+z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B6AA1606A330;
	Mon, 14 Dec 2026 02:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPF+M/+z
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 129001F01563;
	Mon, 14 Dec 2026 02:18:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214713;
	bh=XrFfyEq2qJid7H14nP55HhZNN4CNV1NogXJjZ3yn1PQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MPF+M/+zRTCBGCrQnuokfY+AiWSzS/hp4Ag+TwKwvxwEejAolT0MNx7QH54Q/GEco
	 VkTyWfAgLQjdQGcF+hC3/zHmgvFTikngvIqyZI7nlzK++43bHwS/lErBC29eVUVmxv
	 Xug4XeNUQFbLYNz7smDHv9oCAAfaPpE/wIhB1szxA+8Ch+GaTTwUZLed/EBFGgY5IJ
	 scWVUBgZ/OUy0grir5f3h60Pn+DuzH6SJH6sCbrZy1WthEtau/05VJzcyXArxREL8p
	 oNMY6yTJLmWrPOJbBABXpzQv8Jmn5z3mJbvFGsf5OkhPUxRJaht9aCjOdin9rKhBhz
	 l4eAkxQWRn7dw==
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
Subject: [PATCH v2 32/32] docs: trusted-encrypted: Describe embedded TPMKey policies
Date: Mon, 14 Dec 2026 04:14:19 +0200
Message-ID: <20261214021420.1799762-33-jarkko@kernel.org>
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

Document the supported commands, parameter encodings and PolicyOR
branch selection. Explain how embedded policies affect authorization,
external session handles and trusted key updates.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 .../security/keys/trusted-encrypted.rst       | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/Documentation/security/keys/trusted-encrypted.rst b/Documentation/security/keys/trusted-encrypted.rst
index 335d34afa74c..1ffe75b1e359 100644
--- a/Documentation/security/keys/trusted-encrypted.rst
+++ b/Documentation/security/keys/trusted-encrypted.rst
@@ -609,6 +609,59 @@ policies (``TPMAuthPolicy``).
 ``pubkey`` and ``privkey`` contain the complete marshalled ``TPM2B_PUBLIC``
 and ``TPM2B_PRIVATE``, respectively, including each two-byte size field.
 
+When ``policy`` is present, the kernel can load the sealed data without an
+externally prepared session. It checks up to 24 commands and compares the
+computed policy digest with the object's public area before using the TPM.
+The session uses the object's name algorithm (SHA-1, SHA-256, SHA-384 or
+SHA-512), independently of the selected PCR banks. An embedded policy cannot
+be combined with ``policyhandle=``. Keys with an embedded policy do not
+support ``keyctl update``.
+
+The sequence contains ``TPMPolicy`` entries::
+
+    TPMPolicy ::= SEQUENCE {
+        commandCode	[0] EXPLICIT INTEGER
+        commandPolicy	[1] EXPLICIT OCTET STRING
+    }
+
+``commandPolicy`` omits the TPM command header and policy session handle.
+Supported commands are:
+
+* ``PolicyPCR`` (PCR selection followed by the expected digest without a
+  size field; the TPM wire encoding with a sized digest first is also
+  accepted)
+* ``PolicyAuthValue``
+* ``PolicyCommandCode``
+* ``PolicyLocality``
+* ``PolicyCounterTimer`` (operand without a size field, then the two-byte
+  offset and two-byte operation)
+* ``PolicyRestart`` and ``PolicyOR``
+* ``PolicyPassword`` (only when ``CONFIG_TCG_TPM2_HMAC`` is disabled)
+
+Provide the object authorization value with ``blobauth=`` when required by
+``PolicyAuthValue`` or ``PolicyPassword``. ``PolicyAuthValue`` uses HMAC
+authorization even when bus protection is disabled. ``PolicyPassword`` sends
+the authorization value in plaintext. With bus protection enabled, the kernel
+encrypts and authenticates the unseal response.
+
+``PolicyOR`` takes a marshalled ``TPML_DIGEST`` with two to eight digests.
+A single path can end in ``PolicyOR`` if its digest is in that list. To
+embed alternatives, start each branch with ``PolicyRestart`` and close the
+group with ``PolicyOR``. Each branch must produce the corresponding digest
+in list order. Branches may contain PCR and counter/timer assertions or
+nested alternatives. Put common authorization and locality commands after
+``PolicyOR``.
+
+For example, ``pcr(sha256:7) or pcr(sha256:5)`` is encoded as::
+
+    PolicyRestart
+    PolicyPCR (SHA-256 PCR 7)
+    PolicyRestart
+    PolicyPCR (SHA-256 PCR 5)
+    PolicyOR (digest of the first branch, digest of the second branch)
+
+The kernel tries the second branch only if the first assertion fails.
+
 DCP Blob Format
 ---------------
 
-- 
2.47.3

