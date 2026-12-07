Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661424;
	b=wp0HB/CNgqm5AAhSEiDFt0RqqzShrwZ6HfbUJsHBiZQvviJDULAKPuOHWCfOCGa9FJ11
	 tnxwAtXiUepe5x74HOYR+msspEIINFTIBnnSHO7yp6Qkj1QSmyFprpNjmiFPhiC+OtO+x
	 1WfiNF9F66UPtLzGvAbaHJs3laQAWb1xP1zvLlqn70Nr6bZGcVU0MMPJUgeRZQiXzlJ4i
	 ZNDzBAALr0MHBup7fVNXjG0RzbCBjcL/NpMuyh4Veeg0yIGvkOO/lpXw1aDYmkaWjvsws
	 6sI+6Dw89u0uslNpXtvgmwG7k4rIclAfv8R4egOWohnbJivEaFJXBQqhkC2tKgLsVZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5SLjsAzw+gzTO//edupN4rkBSeYR7AFHdGB1dGa1Hbk=;
	b=l8TmpZQ9NvfFEE2f4VR5dZ0odp+Nt2ZrpKU+NzeJi/nV+yIdBnZ7l+XojMsIum8baJGN
	 LnQ+PXnGGhvxyii8Ob+HmQuNkZf0XEOxSvnHKnEvRLk/VZy1ijA8hy0s8wfHCTUUIYDKB
	 4Nuts/d+tlLPImvAWLxdAaSeaj813zP9DqYgfamZzafZVF6DdBktMPKr16q19mpqdseQm
	 jt3q3WjcTmm56KfD5x74ojy6fr1N4ZV/Zad3cThnfJVzp5x4m8guNX1L0Inqi5B9tzDSS
	 gUdth/IfBD0mT3LMLfNBL2fRDwY3FhRQfQnK6TzBzoN3LBQ0ZFMyNKVi0VgdtKmYOLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJgC47Hh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 26DAA606A322;
	Mon,  7 Dec 2026 16:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJgC47Hh
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 68BA71F0093B;
	Mon,  7 Dec 2026 16:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661424;
	bh=5SLjsAzw+gzTO//edupN4rkBSeYR7AFHdGB1dGa1Hbk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hJgC47HhK3mBUm4rDUMVNDtFAXo4OdC3sAUkErcByDFrDTKpSMqFPm6tI95MdO5q8
	 raXShaGqc8/dBSpyqDrSf36IqtlqMThq+aB6J81Y/CzVnQipVSBNBR9f22jEm+8DaY
	 3v35559OplGS04eDDgW4YRBTtNkEgQwx5r7+uN5HGBVTx1ZNPIm/eWPRnu24YnxxN+
	 mrEcDiCJAdGxsWGyDwETOnIoIjlhdNSQVjKeGFqfT35WOmlauMnd94puoUmMi2QLqH
	 56+Tj0B5QUSbfjUSkSudgOYF0fPrClKUgAVxwnHnErKgm64KH8rLoSiMs9cywpb6Nb
	 7Svju0J70v5qw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	Danilo Krummrich <dakr@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Gary Guo <gary@garyguo.net>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Miguel Ojeda <ojeda@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Trevor Gross <tmgross@umich.edu>
Subject: [PATCH 14/14] docs: trusted-encrypted: Describe TPMKey policies
Date: Mon,  7 Dec 2026 18:35:54 +0200
Message-ID: <20261207163555.1045690-15-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207163555.1045690-1-jarkko@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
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

Document the supported TPMKey policies and supported policy commands.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 .../security/keys/trusted-encrypted.rst       | 74 +++++++++++++------
 1 file changed, 50 insertions(+), 24 deletions(-)

diff --git a/Documentation/security/keys/trusted-encrypted.rst b/Documentation/security/keys/trusted-encrypted.rst
index ddff7c7c2582..5244e0878ea0 100644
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
@@ -579,33 +584,54 @@ available are::
                     RSA2048 or Elliptic Curve) which can be imported by a
                     TPM2_Import() operation.
 
-    2.23.133.10.1.5 TPM Sealed Data.  This is a set of data (up to 128
-                    bytes) which is sealed by the TPM.  It usually
-                    represents a symmetric key and must be unsealed before
-                    use.
+    2.23.133.10.1.5 TPM Sealed Data.  This holds 1 to 128 bytes of data
+                    which must be unsealed before use.
 
 The trusted key code only uses the TPM Sealed Data OID.
 
-emptyAuth is true if the key has well known authorization "".  If it
-is false or not present, the key requires an explicit authorization
-phrase.  This is used by most user space consumers to decide whether
-to prompt for a password.
-
-parent represents the parent key handle, either in the 0x81 MSO space,
-like 0x81000001 for the RSA primary storage key.  Userspace programmes
-also support specifying the primary handle in the 0x40 MSO space.  If
-this happens the Elliptic Curve variant of the primary key using the
-TCG defined template will be generated on the fly into a volatile
-object and used as the parent.  The current kernel code only supports
-the 0x81 MSO form.
-
-pubkey is the binary representation of TPM2B_PRIVATE excluding the
-initial TPM2B header, which can be reconstructed from the ASN.1 octet
-string length.
-
-privkey is the binary representation of TPM2B_PUBLIC excluding the
-initial TPM2B header which can be reconstructed from the ASN.1 octed
-string length.
+``emptyAuth`` is a hint to userspace about whether the object has an empty
+``authValue``. The kernel does not use it to authorize unseal.
+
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
+
+``pubkey`` and ``privkey`` contain the complete marshalled ``TPM2B_PUBLIC``
+and ``TPM2B_PRIVATE``, respectively, including each two-byte size field.
+
+When ``policy`` is present, the kernel can load the sealed data without an
+externally prepared session. It validates up to eight commands and checks the
+computed SHA-256 policy digest against the object's public area before using
+the TPM. The sequence contains ``TPMPolicy`` entries::
+
+    TPMPolicy ::= SEQUENCE {
+        commandCode	[0] EXPLICIT INTEGER
+        commandPolicy	[1] EXPLICIT OCTET STRING
+    }
+
+``commandPolicy`` holds only the marshalled parameters, not the TPM command
+header or policy session handle. Supported commands are:
+
+* ``PolicyPCR`` (an explicit expected PCR digest is required)
+* ``PolicyAuthValue``
+* ``PolicyCommandCode``
+* ``PolicyLocality``
+* ``PolicyCounterTimer``
+* ``PolicyPassword`` (only when ``CONFIG_TCG_TPM2_HMAC`` is disabled)
+
+Provide the object authorization value with ``blobauth=`` when required by
+``PolicyAuthValue`` or ``PolicyPassword``. ``PolicyAuthValue`` uses HMAC
+authorization even when bus protection is disabled. ``PolicyPassword`` sends
+the authorization value in plaintext. With bus protection enabled, the kernel
+encrypts and authenticates the unseal response.
 
 DCP Blob Format
 ---------------
-- 
2.47.3

