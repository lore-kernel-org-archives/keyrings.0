Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214710;
	b=lLdQMPjWcWiSiHQ3koclphNh8sz1h9uhF3LE+e5JAFf1JZEzxzuhtcFsaBYl/hYCHQMB
	 Ent8i5QDDXjjBejEpyWkcyPab8MC92vCEINZyItvIi9XDkK6U9hbDsuXUbL0oiIkOa3km
	 sbhDVXpZ+TiyVnLefSBBthf0S6hiDpX1cnfBBuVHVkHFIldJCQnZuHkzLxiUznfus9QXI
	 /Bu981xBP9o7K4MF1MJpmWggEKcc+xKGnIK3LMy3gWG4GyRa6lqcx/A8WjLyLZUVUmDdv
	 CadsPdOZdpEgrP0WHR7IhZ1LfGRxojD1iD4SsW0e0LGTfkjt4tunDTrsr23Z+OjVqTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214710;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zjm+YezCuArQVYqXycNuk31kvGobGHZZ7z+RhEvbP80=;
	b=b7SOJ4DYSotrlOl3ABV1sZHk2gfm/qhr+IEMb1LMjD3Xic5G1WgnoTkL4OS7LXIxDWu7
	 YQAc3YCt0TALyha3PQQ4sh5FgsQSrE8u/zYqZYMyeFBbbprCIu8YWiDtBjEyoMazRyVwR
	 2ULqW/sBfurFOS2kDll7Zfe9CLYbGc5faI2GuizRLmRlZOHoT6qYv7sCtHjwEfs5+0SPn
	 2Q6PoikQaK8oCMbTSi9TC+KCE8YyyftiZpaXA5kZ5LCE3JqexJnwXP9M9zebL0fwV482V
	 a1c+X9FdVxyd3eG4wr6Ftz5BZApLut2UpPNF2yFt3XqeqvEm6JutCp9ojZ1aQVXZgjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AB+A6Jg1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 555D3606A6A0;
	Mon, 14 Dec 2026 02:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AB+A6Jg1
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7D1011F01566;
	Mon, 14 Dec 2026 02:18:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214710;
	bh=zjm+YezCuArQVYqXycNuk31kvGobGHZZ7z+RhEvbP80=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AB+A6Jg1HSr4aRQzVlDDSMGOnH45Yw4lfMhaAr0WBG6FRnv5cnzbE70FEZx9Wm2jv
	 2EenH8QS1Q+JKrLQD6E+yNOF8mcOfTfPzulgmeoc7Y+TwFGNNDXn3miWxhemwm1z4+
	 Vy99U/TuKWlqMJV/BfDZgdSOyNslJP4wGjPtGWXZJ22jbiC8j4Qqpf6t6lBWq6CS0R
	 yWhBYHdSdJYHwIZM2Ko/hT92EeXEuJyW0W5vlnfwathnDrXpV90UoIXCaikecMYT16
	 YMyv2tSXOimzJ8f+35o0GtZNsKyVKRS6b2D8XGaMZi4/eZalgV38E4hYtpTFKnInaW
	 3ipZkCR3WlA0w==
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
Subject: [PATCH v2 31/32] docs: trusted-encrypted: Document TPMKey fields and hierarchy parents
Date: Mon, 14 Dec 2026 04:14:18 +0200
Message-ID: <20261214021420.1799762-32-jarkko@kernel.org>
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

List the optional fields in the TPMKey grammar and identify unsupported
forms. Describe transient primary creation for hierarchy handles in
addition to the existing persistent parent case.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 .../security/keys/trusted-encrypted.rst       | 25 +++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/Documentation/security/keys/trusted-encrypted.rst b/Documentation/security/keys/trusted-encrypted.rst
index b3c628c85465..335d34afa74c 100644
--- a/Documentation/security/keys/trusted-encrypted.rst
+++ b/Documentation/security/keys/trusted-encrypted.rst
@@ -561,6 +561,11 @@ policy::
     TPMKey ::= SEQUENCE {
         type		OBJECT IDENTIFIER
         emptyAuth	[0] EXPLICIT BOOLEAN OPTIONAL
+        policy		[1] EXPLICIT SEQUENCE OF TPMPolicy OPTIONAL
+        secret		[2] EXPLICIT OCTET STRING OPTIONAL
+        authPolicy	[3] EXPLICIT SEQUENCE OF TPMAuthPolicy OPTIONAL
+        description	[4] EXPLICIT UTF8String OPTIONAL
+        rsaParent	[5] EXPLICIT BOOLEAN OPTIONAL
         parent		INTEGER
         pubkey		OCTET STRING
         privkey		OCTET STRING
@@ -587,13 +592,19 @@ The trusted key code only uses the TPM Sealed Data OID.
 ``emptyAuth`` is a hint to userspace about whether the object has an empty
 ``authValue``. The kernel does not use it to authorize unseal.
 
-parent represents the parent key handle, either in the 0x81 MSO space,
-like 0x81000001 for the RSA primary storage key.  Userspace programmes
-also support specifying the primary handle in the 0x40 MSO space.  If
-this happens the Elliptic Curve variant of the primary key using the
-TCG defined template will be generated on the fly into a volatile
-object and used as the parent.  The current kernel code only supports
-the 0x81 MSO form.
+``parent`` is the parent handle. It can name an existing storage key, for
+example the persistent handle ``0x81000001``, or one of these hierarchies:
+
+* Owner (``0x40000001``)
+* Endorsement (``0x4000000b``)
+* Platform (``0x4000000c``)
+
+For a hierarchy handle, the kernel creates a transient ECC P-256 storage
+primary from the TCG H-2 template with empty hierarchy authorization. The
+kernel flushes the primary once it is no longer needed. RSA primary creation
+via ``rsaParent`` and TPMKey import via ``secret`` are not supported.
+The kernel also rejects ``authPolicy``, the optional list of named, signed
+policies (``TPMAuthPolicy``).
 
 ``pubkey`` and ``privkey`` contain the complete marshalled ``TPM2B_PUBLIC``
 and ``TPM2B_PRIVATE``, respectively, including each two-byte size field.
-- 
2.47.3

