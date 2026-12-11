Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016662;
	b=gjGoguJZbFefp47XuQHcm2JHV7B1ibugsuoTd85pQDDGmEy7iCPC8H3xM2bduEJYwBMI
	 l8T7Zb7W4+m8FKrCxoq7Od8gFLKLCp59amnPl55aiarKJaYtfn2s/qWpf0Il0i7rRmg4Q
	 FpeHH7uNei0DZQitjxMYBczTeBxZB0o7J9xkSmFIqHV1iWcLd/+T+TLB6mSQYiUUWMBDl
	 OgTRVFLiWDYiooum6GrYSPpwO3d5jJhOfIuD/N77rgKRSdV479utvxHkgqq20CpKmEyEh
	 Uzu7faKYlkrcRU4E4FosqBTssSSXc2zMmHOkqC/gvEnbj1Gil2eSmp3DgAz6j7JH9Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016662;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=/8x5AMEpIG1Oc8JvHR1Yp0bv7vmcaE9NSVLavcP0D1Y=;
	b=CW9yUAEgO2cSDcbch7bLsGkpSN1bI62zrUhmh5AODQUTYz7Z4asy5Ne7S8+Amx3UWwQQ
	 m/RULLcSUSGR12341oN56I6hT2rpH9hE9bz9v+fya4J5NqrMTE8fEb/NmISDQaRpngQtp
	 ZQ2E1sspuKqA+LVYR/bC2cFNIbeMkdLLNZvpNuKMHn0nTprnOvm/jtWDz4hFxp0oRhrk7
	 iB3aqojjwDutL0bnyCqXHa1Gy79ZL3aB6txUNVoKs4FEs5oBOrqyUHqKg4G6FcjkFXofh
	 RV/Q1cWKDlYV9VC/JE7uh9TUVQhLPKxk6EFaKyQaoBCcRVWrEepIPayE9Y9ieNjU/vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=H8OMIKcc;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C4A9606A31A;
	Fri, 11 Dec 2026 19:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C4A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=H8OMIKcc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1797016659;
	bh=9EHtSBSPwg/AHaeKBi0tZ9ZPldp/YsgNoL8GNwXFBPs=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=H8OMIKccx37VCTATH4kh9Wcb43Cy3lx0crc7S+TkcwnUCrsjB3Bx9O3YNGcWI9kdH
	 Ofgmq5kG+kVxyGkYKLEndRhh/K0RCSyBHlUJELo9bDQXlokNteZU1gto8uu5IHG1PQ
	 FfJOMb/SXvbXYH85wtGdlb4kqyUwY9rxhy9UrCtY=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:d341::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id CBFC51C0336;
	Fri, 11 Dec 2026 14:17:38 -0500 (EST)
Message-ID: <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
Subject: Re: [PATCH 00/14] KEYS: trusted: Embedded TPMKey policy
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, keyrings@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org, 
	linux-security-module@vger.kernel.org, rust-for-linux@vger.kernel.org, Alec
 Brown <alec.r.brown@oracle.com>, Alexandre Courbot <acourbot@nvidia.com>,
 Alice Ryhl	 <aliceryhl@google.com>, Andreas Hindborg
 <a.hindborg@kernel.org>, Benno Lossin	 <lossin@kernel.org>,
 =?ISO-8859-1?Q?Bj=F6rn?= Roy Baron	 <bjorn3_gh@protonmail.com>, Boqun Feng
 <boqun@kernel.org>, Daniel Almeida	 <daniel.almeida@collabora.com>, "Daniel
 P. Smith" <dpsmith@apertussolutions.com>,  Danilo Krummrich	
 <dakr@kernel.org>, David Howells <dhowells@redhat.com>, Gary Guo	
 <gary@garyguo.net>, James Morris <jmorris@namei.org>, Jason Gunthorpe	
 <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>, Miguel Ojeda
 <ojeda@kernel.org>,  Mimi Zohar <zohar@linux.ibm.com>, Onur
 =?ISO-8859-1?Q?=D6zkan?= <work@onurozkan.dev>, Paul Moore	
 <paul@paul-moore.com>, Peter Huewe <peterhuewe@gmx.de>, Randy Dunlap	
 <rdunlap@infradead.org>, Ross Philipson <ross.philipson@gmail.com>, "Serge
 E. Hallyn" <serge@hallyn.com>, Shuah Khan <skhan@linuxfoundation.org>,
 Tamir Duberstein	 <tamird@kernel.org>, Trevor Gross <tmgross@umich.edu>
Date: Fri, 11 Dec 2026 14:17:37 -0500
In-Reply-To: <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
References: <20261207163555.1045690-1-jarkko@kernel.org>
		 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
		 <20261209055715.GG2380@sol>
	 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
Autocrypt: addr=James.Bottomley@HansenPartnership.com;
 keydata=mQENBE58FlABCADPM714lRLxGmba4JFjkocqpj1/6/Cx+IXezcS22azZetzCXDpm2MfNE
 lecY3qkFjfnoffQiw5rrOO0/oRSATOh8+2fmJ6el7naRbDuh+i8lVESfdlkoqX57H5R8h/UTIp6gn
 1mpNlxjQv6QSZbl551zQ1nmkSVRbA5TbEp4br5GZeJ58esmYDCBwxuFTsSsdzbOBNthLcudWpJZHU
 RfMc0ew24By1nldL9F37AktNcCipKpC2U0NtGlJjYPNSVXrCd1izxKmO7te7BLP+7B4DNj1VRnaf8
 X9+VIApCi/l4Kdx+ZR3aLTqSuNsIMmXUJ3T8JRl+ag7kby/KBp+0OpotABEBAAG0N0phbWVzIEJvd
 HRvbWxleSA8SmFtZXMuQm90dG9tbGV5QEhhbnNlblBhcnRuZXJzaGlwLmNvbT6JAVgEEwEIAEICGw
 MGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAhkBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAml2ZBI
 FCS3GUMIACgkQgUrkfCFIVNZKjQf/deRzlXZClKxTC/Ee2yEPqqS7mm/INUA49KdQQ5oIhSxkUBy0
 9J4qjMIo5F8ZFkFTqikBqeL35LKu7O7rn8WETfX8Bxvos3HUsl3jHo34DES4MUFIpoQPgtiLRGwLb
 K0cVCAArR2u2qj4ABmTRrs1I1kvdjEw6gatOuXtEe/j5O2fvfzTq9GBr0Q3n2IAsFXi4hLlx6VPE8
 tyWUZ8BWJKtih3JAeUiXFvASL3McV0rV9RnU0VbjEQEhSE7PMYhWpnDC9AyBb0lXJllQRvC3NSkUB
 8KVQgNNxRPss0WE/nBoZ4dFA42jTyzTz8lNylxZoAWV7WJb3QxVg4oCodRVrxxrQhSmFtZXMgQm90
 dG9tbGV5IDxqZWpiQGtlcm5lbC5vcmc+iQFVBBMBCAA/AhsDBgsJCAcDAgYVCAIJCgsEFgIDAQIeA
 QIXgBYhBNVgbnPItGJxvq2a34FK5HwhSFTWBQJgS5mYBQkbNYS9AAoJEIFK5HwhSFTWBpwIAL5Bk3
 5FB34U6iHmDzzgdCbxLTs43T/YQyJpcGIvopBvnI/fDY8oSG6Df64/O6B+1R+A8TDp6ZG5ysUWnCC
 6GuIaEHemBYkitMPglR6+sGCMQY7O0mlsPvdssvKK1KI9Bno4VU6ogaF2qVzefSqg1Djmf/DcsxWP
 rI/jdJ8FB5AYR2rjIdDFc+zRdAJuavo1/anyY2wgpFh/3R8IOYAEfWV9nGgYkf9+tA4EIn1sxE0I3
 L5oW2N3mbyRrkzuBwO8ztMCwqEPk7moWzhokcZqMXiAIahaZdkashJC+s2X2RZSGCy+g+pvY5NN4B
 BVG5XwLgVBqbHMTcxE0fbmPqz+q6O0LEphbWVzIEJvdHRvbWxleSA8amVqYkBoYW5zZW5wYXJ0bmV
 yc2hpcC5jb20+iQFXBBMBCABBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAmODZ5ACGwMFCRs1hL0F
 CwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQgUrkfCFIVNZu0Af/TzvL2/NdgAcw9uN3x60H8
 jc4QUq14VpxcFEFEMpcj1morkX/G93V+56HBBaXZj+yK8PhxIA/SIz+sU7C/0YvKuvzakP8ZX/7WJ
 e32SOUtjfr/VTaqjIBzNj6OxLvZpmNbBw7s6DwhhNpHOWqJ/1ml+PtDRDV71IB58yVqQjp1xlNKVl
 ZppcJ5908EJzsFnRIVjiQiDSKoppqB2BCibBbrWcln7CiWMyOC/cco6SIn6twH+f7+aivJ3xGcOE2
 a9gBKF5rNi9TBoX9oyPmshv/TDmnohsVrH7AYXlGYfZTk15SWEiROh1QX8/uD9wl/gcIv5EDUpT/F
 L2jzOsA5663bw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2 
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-09 at 10:55 -0500, James Bottomley wrote:
> On Tue, 2026-12-08 at 21:57 -0800, Eric Biggers wrote:
[...]
> > Note also that all the HMAC values are computed over short
> > messages. Re-expressing those as one-shot operations rather than
> > incremental ones would make that a bit easier and slightly more
> > efficient as well.
>=20
> So basically allocate a fixed message buffer of max size and copy
> into it before doing a one shot HMAC over it and freeing?=C2=A0 Yes, we
> can do that because our longest HMAC sequence is roughly 4x the hash
> size (so a 256 byte buffer for sha512).

There turned out to be no efficiency gain with this, and we compute
hashes over the entire command body anyway, so it's easier to verify as
a drop in replacement if the current form is kept without allocating
and cleaning up a consolidated buffer.  The way it works is that a new
tpm_hash.h is doing the switches and with a constant hash and code unit
proximity, the compiler seems to do a good optimization job at reducing
unnecessary conditional branching.  This could all be moved into lib,
but keeping it in tpm allows us to use the TPM algorithm number as the
switch rather than having to flip back and forward between crypto and
TPM algorithm numbers.

I will note this is still a technical regression because I can't make
sm3-256 work (the lib routines have no hmac equivalents).  However, I
don't think I've ever bothered to test it anyway and I'm sure the
Chinese contingent has enough AI power to fix this is they care.

I've checked it in a VM against policy coded keys with sha1, sha256 and
sha384 name algorithms, so I'm fairly certain it's working.

Regards,

James

-----8>8>8><8<8<8-------------
From: James Bottomley <James.Bottomley@HansenPartnership.com>
Subject: [PATCH] tpm: add policy sessions

TPM security uses hmac sessions to implement data protection and
integrity.  The hash algorithm of these sessions isn't exposed to the
user (and doesn't depend on the object being authorized) so it is
currently fixed at a safe sha256.  Policy sessions may also be used
for the same purpose and in addition, they can be used to express a
rich policy language.  However, the session hash of policy sessions is
defined to be the same as the name algorithm of the TPM object they're
operating on, so we must update the session code to allow a variable
hash algorithm instead of the fixed sha256 one.  Note that while this
affects most of the code, the KDFe algorithm still uses a fixed sha256
algorithm because it is define to follow the name algorithm of the
salt encryption key (which is a key we derive from the null seed and
set its name algorithm to sha256).

Signed-off-by: James Bottomley <James.Bottomley@HansenPartnership.com>
---
 drivers/char/tpm/tpm2-sessions.c | 355 ++++++++++++++++++-------------
 include/linux/tpm.h              |   7 +
 include/linux/tpm_hash.h         | 178 ++++++++++++++++
 3 files changed, 397 insertions(+), 143 deletions(-)
 create mode 100644 include/linux/tpm_hash.h

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessi=
ons.c
index 0775c5cece80..79751cd8b9a5 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -66,10 +66,10 @@
 #include "tpm.h"
 #include <linux/random.h>
 #include <linux/scatterlist.h>
+#include <linux/tpm_hash.h>
 #include <linux/unaligned.h>
 #include <crypto/kpp.h>
 #include <crypto/ecdh.h>
-#include <crypto/sha2.h>
 #include <crypto/utils.h>
=20
 /* maximum number of names the TPM must remember for authorization */
@@ -100,10 +100,10 @@ struct tpm2_auth {
 	/*
 	 * the size here is variable and set by the size of our_nonce
 	 * which must be between 16 and the name hash length. we set
-	 * the maximum sha256 size for the greatest protection
+	 * the maximum hash size for the greatest protection
 	 */
-	u8 our_nonce[SHA256_DIGEST_SIZE];
-	u8 tpm_nonce[SHA256_DIGEST_SIZE];
+	u8 our_nonce[HASH_MAX_DIGESTSIZE];
+	u8 tpm_nonce[HASH_MAX_DIGESTSIZE];
 	/*
 	 * the salt is only used across the session command/response
 	 * after that it can be used as a scratch area
@@ -114,17 +114,15 @@ struct tpm2_auth {
 		u8 scratch[AES_KEY_BYTES + AES_BLOCK_SIZE];
 	};
 	/*
-	 * the session key and passphrase are the same size as the
-	 * name digest (sha256 again).  The session key is constant
-	 * for the use of the session and the passphrase can change
-	 * with every invocation.
-	 *
-	 * Note: these fields must be adjacent and in this order
-	 * because several HMAC/KDF schemes use the combination of the
-	 * session_key and passphrase.
+	 * The session_key and passphrase must be next to each other
+	 * to allow us to hash them as a unit.  With a variable hash,
+	 * this means that the passphrase must occur exactly one hash
+	 * size after the session_key, so make session_key house both
+	 * and passphrase is a pointer into where the passphrase
+	 * begins in session_key.
 	 */
-	u8 session_key[SHA256_DIGEST_SIZE];
-	u8 passphrase[SHA256_DIGEST_SIZE];
+	u8 session_key[2*HASH_MAX_DIGESTSIZE];
+	u8 *passphrase;
 	int passphrase_len;
 	struct aes_enckey aes_key;
 	/* saved session attributes: */
@@ -137,10 +135,14 @@ struct tpm2_auth {
 	 * we must compute and remember
 	 */
 	u32 name_h[AUTH_MAX_NAMES];
-	u8 name[AUTH_MAX_NAMES][2 + SHA512_DIGEST_SIZE];
+	u8 name[AUTH_MAX_NAMES][2 + HASH_MAX_DIGESTSIZE];
+	u16 tpm_hash;
+	struct tpm_chip *chip;	/* needed as context for DEFINE_FREE below */
+
 };
=20
 #ifdef CONFIG_TCG_TPM2_HMAC
+
 /*
  * Name Size based on TPM algorithm (assumes no hash bigger than 255)
  */
@@ -148,19 +150,11 @@ static int name_size(const u8 *name)
 {
 	u16 hash_alg =3D get_unaligned_be16(name);
=20
-	switch (hash_alg) {
-	case TPM_ALG_SHA1:
-		return SHA1_DIGEST_SIZE + 2;
-	case TPM_ALG_SHA256:
-		return SHA256_DIGEST_SIZE + 2;
-	case TPM_ALG_SHA384:
-		return SHA384_DIGEST_SIZE + 2;
-	case TPM_ALG_SHA512:
-		return SHA512_DIGEST_SIZE + 2;
-	default:
-		pr_warn("tpm: unsupported name algorithm: 0x%04x\n", hash_alg);
-		return -EINVAL;
-	}
+	if (tpm2_hash_valid(hash_alg))
+		return tpm2_hash_digestsize(hash_alg) + 2;
+
+	pr_warn("tpm: unsupported name algorithm: 0x%04x\n", hash_alg);
+	return -EINVAL;
 }
=20
 static int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
@@ -362,7 +356,7 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip,=
 struct tpm_buf *buf,
 				 int passphrase_len)
 {
 #ifdef CONFIG_TCG_TPM2_HMAC
-	u8 nonce[SHA256_DIGEST_SIZE];
+	u8 nonce[HASH_MAX_DIGESTSIZE];
 	struct tpm2_auth *auth;
 	u32 len;
 #endif
@@ -373,8 +367,14 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip=
, struct tpm_buf *buf,
 	}
=20
 #ifdef CONFIG_TCG_TPM2_HMAC
-	/* The first write to /dev/tpm{rm0} will flush the session. */
-	attributes |=3D TPM2_SA_CONTINUE_SESSION;
+	auth =3D chip->auth;
+
+	/*
+	 * The first write to /dev/tpm{rm0} will flush the session. We
+	 * can only use continuing sessions for HMAC not Policy
+	 */
+	if (tpm2_handle_mso(auth->handle) !=3D TPM2_MSO_POLICY)
+		attributes |=3D TPM2_SA_CONTINUE_SESSION;
=20
 	/*
 	 * The Architecture Guide requires us to strip trailing zeros
@@ -383,11 +383,17 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chi=
p, struct tpm_buf *buf,
 	while (passphrase && passphrase_len > 0 && passphrase[passphrase_len - 1]=
 =3D=3D '\0')
 		passphrase_len--;
=20
-	auth =3D chip->auth;
+	const int digest_size =3D tpm2_hash_digestsize(auth->tpm_hash);
 	auth->attrs =3D attributes;
 	auth->passphrase_len =3D passphrase_len;
-	if (passphrase_len)
+	if (passphrase_len) {
+		/*
+		 * place the passphrase immediately adjacent to
+		 * the session key
+		 */
+		auth->passphrase =3D auth->session_key + digest_size;
 		memcpy(auth->passphrase, passphrase, passphrase_len);
+	}
=20
 	if (auth->session !=3D tpm_buf_length(buf)) {
 		/* we're not the first session */
@@ -398,23 +404,23 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chi=
p, struct tpm_buf *buf,
 		}
=20
 		/* add our new session */
-		len +=3D 9 + 2 * SHA256_DIGEST_SIZE;
+		len +=3D 9 + 2 * digest_size;
 		put_unaligned_be32(len, &buf->data[auth->session]);
 	} else {
-		tpm_buf_append_u32(buf, 9 + 2 * SHA256_DIGEST_SIZE);
+		tpm_buf_append_u32(buf, 9 + 2 * digest_size);
 	}
=20
 	/* random number for our nonce */
-	get_random_bytes(nonce, sizeof(nonce));
-	memcpy(auth->our_nonce, nonce, sizeof(nonce));
+	get_random_bytes(nonce, digest_size);
+	memcpy(auth->our_nonce, nonce, digest_size);
 	tpm_buf_append_u32(buf, auth->handle);
 	/* our new nonce */
-	tpm_buf_append_u16(buf, SHA256_DIGEST_SIZE);
-	tpm_buf_append(buf, nonce, SHA256_DIGEST_SIZE);
+	tpm_buf_append_u16(buf, digest_size);
+	tpm_buf_append(buf, nonce, digest_size);
 	tpm_buf_append_u8(buf, auth->attrs);
 	/* and put a placeholder for the hmac */
-	tpm_buf_append_u16(buf, SHA256_DIGEST_SIZE);
-	tpm_buf_append(buf, nonce, SHA256_DIGEST_SIZE);
+	tpm_buf_append_u16(buf, digest_size);
+	tpm_buf_append(buf, nonce, digest_size);
 #endif
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_hmac_session);
@@ -425,39 +431,47 @@ static int tpm2_create_primary(struct tpm_chip *chip,=
 u32 hierarchy,
 			       u32 *handle, u8 *name);
=20
 /*
- * assume hash sha256 and nonces u, v of size SHA256_DIGEST_SIZE but
+ * Assume variable hash and nonces u, v of hash digest size but
  * otherwise standard tpm2_KDFa.  Note output is in bytes not bits.
  */
 static void tpm2_KDFa(u8 *key, u32 key_len, const char *label, u8 *u,
-		      u8 *v, u32 bytes, u8 *out)
+		      u8 *v, int bytes, u8 *out, const u16 tpm_hash)
 {
 	u32 counter =3D 1;
 	const __be32 bits =3D cpu_to_be32(bytes * 8);
+	const int digest_size =3D tpm2_hash_digestsize(tpm_hash);
=20
 	while (bytes > 0) {
-		struct hmac_sha256_ctx hctx;
+		union tpm2_hmac_ctx hctx;
 		__be32 c =3D cpu_to_be32(counter);
=20
-		hmac_sha256_init_usingrawkey(&hctx, key, key_len);
-		hmac_sha256_update(&hctx, (u8 *)&c, sizeof(c));
-		hmac_sha256_update(&hctx, label, strlen(label) + 1);
-		hmac_sha256_update(&hctx, u, SHA256_DIGEST_SIZE);
-		hmac_sha256_update(&hctx, v, SHA256_DIGEST_SIZE);
-		hmac_sha256_update(&hctx, (u8 *)&bits, sizeof(bits));
-		hmac_sha256_final(&hctx, out);
+		tpm2_hmac_init(tpm_hash, &hctx, key, key_len);
+		tpm2_hmac_update(tpm_hash, &hctx, (u8 *)&c, sizeof(c));
+		tpm2_hmac_update(tpm_hash, &hctx, label, strlen(label)+1);
+		tpm2_hmac_update(tpm_hash, &hctx, u, digest_size);
+		tpm2_hmac_update(tpm_hash, &hctx, v, digest_size);
+		tpm2_hmac_update(tpm_hash, &hctx, (u8 *)&bits, sizeof(bits));
+		if (bytes < digest_size) {
+			u8 buf[HASH_MAX_DIGESTSIZE];
+
+			tpm2_hmac_final(tpm_hash, &hctx, buf);
+			memcpy(out, buf, bytes);
+		} else {
+			tpm2_hmac_final(tpm_hash, &hctx, out);
+		}
=20
-		bytes -=3D SHA256_DIGEST_SIZE;
+		bytes -=3D digest_size;
 		counter++;
-		out +=3D SHA256_DIGEST_SIZE;
+		out +=3D digest_size;
 	}
 }
=20
 /*
- * Somewhat of a bastardization of the real KDFe.  We're assuming
- * we're working with known point sizes for the input parameters and
- * the hash algorithm is fixed at sha256.  Because we know that the
- * point size is 32 bytes like the hash size, there's no need to loop
- * in this KDF.
+ * Somewhat of a bastardization of the real KDFe.  We're assuming we're
+ * working with known point sizes for the input parameters and the hash
+ * algorithm is fixed at sha256 (name algorithm of the kernel generated
+ * null key).  Because we know that the point size is 32 bytes like the
+ * hash size, there's no need to loop in this KDF.
  */
 static void tpm2_KDFe(u8 z[EC_PT_SZ], const char *str, u8 *pt_u, u8 *pt_v,
 		      u8 *out)
@@ -604,16 +618,16 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, =
struct tpm_buf *buf)
 	off_t offset_s =3D TPM_HEADER_SIZE, offset_p;
 	u8 *hmac =3D NULL;
 	u32 attrs;
-	u8 cphash[SHA256_DIGEST_SIZE];
-	struct sha256_ctx sctx;
-	struct hmac_sha256_ctx hctx;
+	u8 cphash[HASH_MAX_DIGESTSIZE];
+	union tpm2_hash_ctx sctx;
+	union tpm2_hmac_ctx hctx;
 	int ret;
=20
 	if (!auth) {
 		ret =3D -EIO;
 		goto err;
 	}
-
+	const int digest_size =3D tpm2_hash_digestsize(auth->tpm_hash);
 	/* save the command code in BE format */
 	auth->ordinal =3D head->ordinal;
=20
@@ -687,10 +701,10 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, =
struct tpm_buf *buf)
 		u16 len;
=20
 		/* need key and IV */
-		tpm2_KDFa(auth->session_key, SHA256_DIGEST_SIZE
+		tpm2_KDFa(auth->session_key, digest_size
 			  + auth->passphrase_len, "CFB", auth->our_nonce,
 			  auth->tpm_nonce, AES_KEY_BYTES + AES_BLOCK_SIZE,
-			  auth->scratch);
+			  auth->scratch, auth->tpm_hash);
=20
 		len =3D tpm_buf_read_u16(buf, &offset_p);
 		aes_prepareenckey(&auth->aes_key, auth->scratch, AES_KEY_BYTES);
@@ -701,9 +715,10 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, s=
truct tpm_buf *buf)
 		offset_p -=3D 2;
 	}
=20
-	sha256_init(&sctx);
+	tpm2_hash_init(auth->tpm_hash, &sctx);
 	/* ordinal is already BE */
-	sha256_update(&sctx, (u8 *)&head->ordinal, sizeof(head->ordinal));
+	tpm2_hash_update(auth->tpm_hash, &sctx,
+			 (u8 *)&head->ordinal, sizeof(head->ordinal));
 	/* add the handle names */
 	for (i =3D 0; i < handles; i++) {
 		enum tpm2_mso_type mso =3D tpm2_handle_mso(auth->name_h[i]);
@@ -715,27 +730,27 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, =
struct tpm_buf *buf)
 			if (ret < 0)
 				goto err;
=20
-			sha256_update(&sctx, auth->name[i], ret);
+			tpm2_hash_update(auth->tpm_hash, &sctx,
+					 auth->name[i], ret);
 		} else {
 			__be32 h =3D cpu_to_be32(auth->name_h[i]);
=20
-			sha256_update(&sctx, (u8 *)&h, 4);
+			tpm2_hash_update(auth->tpm_hash, &sctx, (u8 *)&h, 4);
 		}
 	}
 	if (offset_s !=3D tpm_buf_length(buf))
-		sha256_update(&sctx, &buf->data[offset_s],
-			      tpm_buf_length(buf) - offset_s);
-	sha256_final(&sctx, cphash);
+		tpm2_hash_update(auth->tpm_hash, &sctx, &buf->data[offset_s],
+				    tpm_buf_length(buf) - offset_s);
+	tpm2_hash_final(auth->tpm_hash, &sctx, cphash);
=20
 	/* now calculate the hmac */
-	hmac_sha256_init_usingrawkey(&hctx, auth->session_key,
-				     sizeof(auth->session_key) +
-					     auth->passphrase_len);
-	hmac_sha256_update(&hctx, cphash, sizeof(cphash));
-	hmac_sha256_update(&hctx, auth->our_nonce, sizeof(auth->our_nonce));
-	hmac_sha256_update(&hctx, auth->tpm_nonce, sizeof(auth->tpm_nonce));
-	hmac_sha256_update(&hctx, &auth->attrs, 1);
-	hmac_sha256_final(&hctx, hmac);
+	tpm2_hmac_init(auth->tpm_hash, &hctx, auth->session_key, digest_size
+		       + auth->passphrase_len);
+	tpm2_hmac_update(auth->tpm_hash, &hctx, cphash, digest_size);
+	tpm2_hmac_update(auth->tpm_hash, &hctx, auth->our_nonce, digest_size);
+	tpm2_hmac_update(auth->tpm_hash, &hctx, auth->tpm_nonce, digest_size);
+	tpm2_hmac_update(auth->tpm_hash, &hctx, &auth->attrs, 1);
+	tpm2_hmac_final(auth->tpm_hash, &hctx, hmac);
 	return 0;
=20
 err:
@@ -777,16 +792,18 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip=
, struct tpm_buf *buf,
 	struct tpm_header *head =3D (struct tpm_header *)buf->data;
 	struct tpm2_auth *auth =3D chip->auth;
 	off_t offset_s, offset_p;
-	u8 rphash[SHA256_DIGEST_SIZE];
+	u8 rphash[HASH_MAX_DIGESTSIZE];
 	u32 attrs, cc;
-	struct sha256_ctx sctx;
-	struct hmac_sha256_ctx hctx;
+	union tpm2_hash_ctx sctx;
+	union tpm2_hmac_ctx hctx;
 	u16 tag =3D be16_to_cpu(head->tag);
 	int parm_len, len, i, handles;
=20
 	if (!auth)
 		return rc;
=20
+	const int digest_size =3D tpm2_hash_digestsize(auth->tpm_hash);
+
 	cc =3D be32_to_cpu(auth->ordinal);
=20
 	if (auth->session >=3D TPM_HEADER_SIZE) {
@@ -826,7 +843,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, =
struct tpm_buf *buf,
 	len =3D tpm_buf_read_u16(buf, &offset_s);
 	if (offset_s + len > tpm_buf_length(buf))
 		goto out;
-	if (len !=3D SHA256_DIGEST_SIZE)
+	if (len !=3D digest_size)
 		goto out;
 	memcpy(auth->tpm_nonce, &buf->data[offset_s], len);
 	offset_s +=3D len;
@@ -834,32 +851,34 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip=
, struct tpm_buf *buf,
 	len =3D tpm_buf_read_u16(buf, &offset_s);
 	if (offset_s + len !=3D tpm_buf_length(buf))
 		goto out;
-	if (len !=3D SHA256_DIGEST_SIZE)
+	if (len !=3D digest_size)
 		goto out;
 	/*
 	 * offset_s points to the HMAC. now calculate comparison, beginning
 	 * with rphash
 	 */
-	sha256_init(&sctx);
+	tpm2_hash_init(auth->tpm_hash, &sctx);
 	/* yes, I know this is now zero, but it's what the standard says */
-	sha256_update(&sctx, (u8 *)&head->return_code,
-		      sizeof(head->return_code));
+	tpm2_hash_update(auth->tpm_hash, &sctx, (u8 *)&head->return_code,
+			 sizeof(head->return_code));
 	/* ordinal is already BE */
-	sha256_update(&sctx, (u8 *)&auth->ordinal, sizeof(auth->ordinal));
-	sha256_update(&sctx, &buf->data[offset_p], parm_len);
-	sha256_final(&sctx, rphash);
+	tpm2_hash_update(auth->tpm_hash, &sctx,
+			 (u8 *)&auth->ordinal, sizeof(auth->ordinal));
+	tpm2_hash_update(auth->tpm_hash, &sctx, &buf->data[offset_p], parm_len);
+	tpm2_hash_final(auth->tpm_hash, &sctx, rphash);
=20
 	/* now calculate the hmac */
-	hmac_sha256_init_usingrawkey(&hctx, auth->session_key,
-				     sizeof(auth->session_key) +
-					     auth->passphrase_len);
-	hmac_sha256_update(&hctx, rphash, sizeof(rphash));
-	hmac_sha256_update(&hctx, auth->tpm_nonce, sizeof(auth->tpm_nonce));
-	hmac_sha256_update(&hctx, auth->our_nonce, sizeof(auth->our_nonce));
-	hmac_sha256_update(&hctx, &auth->attrs, 1);
+	tpm2_hmac_init(auth->tpm_hash, &hctx, auth->session_key, digest_size
+		       + auth->passphrase_len);
+	tpm2_hmac_update(auth->tpm_hash, &hctx, rphash, digest_size);
+	tpm2_hmac_update(auth->tpm_hash, &hctx, auth->tpm_nonce, digest_size);
+	tpm2_hmac_update(auth->tpm_hash, &hctx, auth->our_nonce, digest_size);
+	tpm2_hmac_update(auth->tpm_hash, &hctx, &auth->attrs, 1);
 	/* we're done with the rphash, so put our idea of the hmac there */
-	hmac_sha256_final(&hctx, rphash);
-	if (crypto_memneq(rphash, &buf->data[offset_s], SHA256_DIGEST_SIZE)) {
+	tpm2_hmac_final(auth->tpm_hash, &hctx, rphash);
+	if (memcmp(rphash, &buf->data[offset_s], digest_size) =3D=3D 0) {
+		rc =3D 0;
+	} else {
 		dev_err(&chip->dev, "TPM: HMAC check failed\n");
 		goto out;
 	}
@@ -868,10 +887,10 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip=
, struct tpm_buf *buf,
 	/* now do response decryption */
 	if (auth->attrs & TPM2_SA_ENCRYPT) {
 		/* need key and IV */
-		tpm2_KDFa(auth->session_key, SHA256_DIGEST_SIZE
+		tpm2_KDFa(auth->session_key, digest_size
 			  + auth->passphrase_len, "CFB", auth->tpm_nonce,
 			  auth->our_nonce, AES_KEY_BYTES + AES_BLOCK_SIZE,
-			  auth->scratch);
+			  auth->scratch, auth->tpm_hash);
=20
 		len =3D tpm_buf_read_u16(buf, &offset_p);
 		aes_prepareenckey(&auth->aes_key, auth->scratch, AES_KEY_BYTES);
@@ -882,12 +901,11 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip=
, struct tpm_buf *buf,
=20
  out:
 	if ((auth->attrs & TPM2_SA_CONTINUE_SESSION) =3D=3D 0) {
-		if (rc)
-			/* manually close the session if it wasn't consumed */
-			tpm2_flush_context(chip, auth->handle);
+		if (!rc)
+			/* no error means auth session was already flushed */
+			auth->handle =3D 0;
=20
-		kfree_sensitive(auth);
-		chip->auth =3D NULL;
+		tpm2_end_auth_session(chip);
 	} else {
 		/* reset for next use  */
 		auth->session =3D TPM_HEADER_SIZE;
@@ -897,6 +915,19 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip,=
 struct tpm_buf *buf,
 }
 EXPORT_SYMBOL(tpm_buf_check_hmac_response);
=20
+static void tpm2_free_auth(struct tpm2_auth *auth)
+{
+	if (!auth)
+		return;
+
+	if (auth->chip && auth->handle)
+		tpm2_flush_context(auth->chip, auth->handle);
+
+	kfree_sensitive(auth);
+}
+
+DEFINE_FREE(tpm2_free_auth, struct tpm2_auth *, tpm2_free_auth(_T))
+
 /**
  * tpm2_end_auth_session() - kill the allocated auth session
  * @chip: the TPM chip structure
@@ -909,13 +940,7 @@ EXPORT_SYMBOL(tpm_buf_check_hmac_response);
  */
 void tpm2_end_auth_session(struct tpm_chip *chip)
 {
-	struct tpm2_auth *auth =3D chip->auth;
-
-	if (!auth)
-		return;
-
-	tpm2_flush_context(chip, auth->handle);
-	kfree_sensitive(auth);
+	tpm2_free_auth(chip->auth);
 	chip->auth =3D NULL;
 }
 EXPORT_SYMBOL(tpm2_end_auth_session);
@@ -927,23 +952,24 @@ static int tpm2_parse_start_auth_session(struct tpm2_=
auth *auth,
 	u32 tot_len =3D be32_to_cpu(head->length);
 	off_t offset =3D TPM_HEADER_SIZE;
 	u32 val;
+	const int digest_size =3D tpm2_hash_digestsize(auth->tpm_hash);
=20
 	/* we're starting after the header so adjust the length */
 	tot_len -=3D TPM_HEADER_SIZE;
=20
 	/* should have handle plus nonce */
-	if (tot_len !=3D 4 + 2 + sizeof(auth->tpm_nonce))
+	if (tot_len !=3D 4 + 2 + digest_size)
 		return -EINVAL;
=20
 	auth->handle =3D tpm_buf_read_u32(buf, &offset);
 	val =3D tpm_buf_read_u16(buf, &offset);
-	if (val !=3D sizeof(auth->tpm_nonce))
+	if (val !=3D digest_size)
 		return -EINVAL;
-	memcpy(auth->tpm_nonce, &buf->data[offset], sizeof(auth->tpm_nonce));
+	memcpy(auth->tpm_nonce, &buf->data[offset], digest_size);
 	/* now compute the session key from the nonces */
 	tpm2_KDFa(auth->salt, sizeof(auth->salt), "ATH", auth->tpm_nonce,
-		  auth->our_nonce, sizeof(auth->session_key),
-		  auth->session_key);
+		  auth->our_nonce, digest_size, auth->session_key,
+		  auth->tpm_hash);
=20
 	return 0;
 }
@@ -987,21 +1013,16 @@ static int tpm2_load_null(struct tpm_chip *chip, u32=
 *null_key)
 	return rc;
 }
=20
-/**
- * tpm2_start_auth_session() - Create an a HMAC authentication session
- * @chip:	A TPM chip
- *
- * Loads the ephemeral key (null seed), and starts an HMAC authenticated
- * session. The null seed is flushed before the return.
- *
- * Returns zero on success, or a POSIX error code.
- */
-int tpm2_start_auth_session(struct tpm_chip *chip)
+static int __tpm2_start_session(struct tpm_chip *chip, u8 type, u16 tpm_ha=
sh)
 {
 	struct tpm_buf *buf __free(kfree) =3D NULL;
-	struct tpm2_auth *auth;
+	struct tpm2_auth *auth __free(tpm2_free_auth) =3D NULL;
 	u32 null_key;
 	int rc;
+	int digest_size;
+
+	if (!tpm2_hash_valid(tpm_hash))
+		return -EINVAL;
=20
 	if (chip->auth)
 		return 0;
@@ -1010,19 +1031,20 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	if (!auth)
 		return -ENOMEM;
=20
+	auth->chip =3D chip;
+	auth->tpm_hash =3D tpm_hash;
+
+	digest_size =3D tpm2_hash_digestsize(auth->tpm_hash);
+
 	rc =3D tpm2_load_null(chip, &null_key);
-	if (rc) {
-		kfree_sensitive(auth);
+	if (rc)
 		return rc;
-	}
=20
 	auth->session =3D TPM_HEADER_SIZE;
=20
 	buf =3D kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf) {
-		kfree_sensitive(auth);
+	if (!buf)
 		return -ENOMEM;
-	}
=20
 	tpm_buf_init(buf, TPM_BUFSIZE);
 	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_START_AUTH_SESS);
@@ -1031,19 +1053,18 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	/* bind key handle */
 	tpm_buf_append_u32(buf, TPM2_RH_NULL);
 	/* nonce caller */
-	get_random_bytes(auth->our_nonce, sizeof(auth->our_nonce));
-	tpm_buf_append_u16(buf, sizeof(auth->our_nonce));
-	tpm_buf_append(buf, auth->our_nonce, sizeof(auth->our_nonce));
+	get_random_bytes(auth->our_nonce, digest_size);
+	tpm_buf_append_u16(buf, digest_size);
+	tpm_buf_append(buf, auth->our_nonce, digest_size);
=20
 	/* append encrypted salt and squirrel away unencrypted in auth */
 	rc =3D tpm_buf_append_salt(buf, chip, auth);
 	if (rc) {
 		tpm2_flush_context(chip, null_key);
-		kfree_sensitive(auth);
 		return rc;
 	}
 	/* session type (HMAC, audit or policy) */
-	tpm_buf_append_u8(buf, TPM2_SE_HMAC);
+	tpm_buf_append_u8(buf, type);
=20
 	/* symmetric encryption parameters */
 	/* symmetric algorithm */
@@ -1053,7 +1074,7 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	/* symmetric algorithm mode (must be CFB) */
 	tpm_buf_append_u16(buf, TPM_ALG_CFB);
 	/* hash algorithm for session */
-	tpm_buf_append_u16(buf, TPM_ALG_SHA256);
+	tpm_buf_append_u16(buf, tpm_hash);
=20
 	rc =3D tpm_ret_to_err(tpm_transmit_cmd(chip, buf, 0, "StartAuthSession"))=
;
 	tpm2_flush_context(chip, null_key);
@@ -1062,13 +1083,26 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 		rc =3D tpm2_parse_start_auth_session(auth, buf);
=20
 	if (rc =3D=3D TPM2_RC_SUCCESS) {
-		chip->auth =3D auth;
+		chip->auth =3D no_free_ptr(auth);
 		return 0;
 	}
=20
-	kfree_sensitive(auth);
 	return rc;
 }
+
+/**
+ * tpm2_start_auth_session() - Create an a HMAC authentication session
+ * @chip:	A TPM chip
+ *
+ * Loads the ephemeral key (null seed), and starts an HMAC authenticated
+ * session. The null seed is flushed before the return.
+ *
+ * Returns zero on success, or a POSIX error code.
+ */
+int tpm2_start_auth_session(struct tpm_chip *chip)
+{
+	return __tpm2_start_session(chip, TPM2_SE_HMAC, TPM_ALG_SHA256);
+}
 EXPORT_SYMBOL(tpm2_start_auth_session);
=20
 /*
@@ -1085,6 +1119,41 @@ EXPORT_SYMBOL(tpm2_start_auth_session);
 	TPM2_OA_DECRYPT | \
 	TPM2_OA_RESTRICTED)
=20
+/**
+ * tpm2_start_policy_session - create a policy session with the TPM
+ * @chip: the TPM chip structure to create the session with
+ * @handle: the policy session handle
+ * @tpm_hash: the tpm hash algorithm number for the policy
+ *
+ * This function loads the NULL seed from its saved context and starts
+ * a policy session on the null seed, fills in the @chip->auth
+ * structure to contain all the session details necessary for
+ * performing the HMAC, encrypt and decrypt operations and returns.
+ * The NULL seed is flushed before this function returns.
+ *
+ * Note the hash algorthim has to match the name algorithm of the TPM
+ * object the policy will be used to authorize.
+ *
+ * Return: zero on success or actual error encountered.
+ */
+int tpm2_start_policy_session(struct tpm_chip *chip, u32 *handle, u16 tpm_=
hash)
+{
+	int rc;
+
+	/* may have a lazy HMAC session  */
+	if (chip->auth)
+		tpm2_end_auth_session(chip);
+
+	rc =3D __tpm2_start_session(chip, TPM2_SE_POLICY, tpm_hash);
+	if (rc)
+		return rc;
+
+	*handle =3D chip->auth->handle;
+
+	return rc;
+}
+EXPORT_SYMBOL(tpm2_start_policy_session);
+
 /**
  * tpm2_parse_create_primary() - parse the data returned from TPM_CC_CREAT=
E_PRIMARY
  *
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index 0db277af45c3..26cf0e1b1150 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -305,6 +305,8 @@ static inline struct tpm2_auth *tpm2_chip_auth(struct t=
pm_chip *chip)
 #endif
 }
=20
+int tpm2_start_auth_session(struct tpm_chip *chip);
+int tpm2_start_policy_session(struct tpm_chip *chip, u32 *handle, u16 hash=
);
 int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
 			u32 handle, u8 *name);
 void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *bu=
f,
@@ -327,6 +329,11 @@ static inline int tpm2_start_auth_session(struct tpm_c=
hip *chip)
 {
 	return 0;
 }
+static inline int tpm2_start_policy_session(struct tpm_chip *chip, u32 *ha=
ndle,
+					    u16 hash)
+{
+	return -EINVAL;
+}
 static inline void tpm2_end_auth_session(struct tpm_chip *chip)
 {
 }
diff --git a/include/linux/tpm_hash.h b/include/linux/tpm_hash.h
new file mode 100644
index 000000000000..e011db452467
--- /dev/null
+++ b/include/linux/tpm_hash.h
@@ -0,0 +1,178 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef __LINUX_TPM_HASH_H__
+#define __LINUX_TPM_HASH_H__
+
+#include <crypto/sha1.h>
+#include <crypto/sha2.h>
+
+#include <linux/tpm_command.h>
+
+union tpm2_hmac_ctx {
+	struct hmac_sha1_ctx sha1;
+	struct hmac_sha256_ctx sha256;
+	struct hmac_sha384_ctx sha384;
+	struct hmac_sha512_ctx sha512;
+};
+
+union tpm2_hash_ctx {
+	struct sha1_ctx sha1;
+	struct sha256_ctx sha256;
+	struct sha384_ctx sha384;
+	struct sha512_ctx sha512;
+};
+
+/* single validation function which must be called first */
+static inline bool tpm2_hash_valid(u16 tpm_hash) {
+	switch (tpm_hash) {
+	case TPM_ALG_SHA1:
+	case TPM_ALG_SHA256:
+	case TPM_ALG_SHA384:
+	case TPM_ALG_SHA512:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static inline int tpm2_hash_digestsize(const u16 tpm_hash)
+{
+	switch (tpm_hash) {
+	case TPM_ALG_SHA1:
+		return SHA1_DIGEST_SIZE;
+	case TPM_ALG_SHA256:
+		return SHA256_DIGEST_SIZE;
+	case TPM_ALG_SHA384:
+		return SHA384_DIGEST_SIZE;
+	case TPM_ALG_SHA512:
+		return SHA512_DIGEST_SIZE;
+	default:
+		/*
+		 * never reached if error handling properly done at the
+		 * beginning
+		 */
+		return -EINVAL;
+	}
+}
+
+/*
+ * internal routines to handle hash switching.  Note that error handling
+ * is done prior to calling these, so the hash is checked to be valid
+ * before that.  Additionally, the functions are static and the hash
+ * seen to be constant, so the compiler can easily optimize.
+ */
+static inline void tpm2_hmac_init(const u16 tpm_hash, union tpm2_hmac_ctx =
*ctx,
+				  u8 *key, u32 key_len)
+{
+	switch (tpm_hash) {
+	case TPM_ALG_SHA1:
+		hmac_sha1_init_usingrawkey(&ctx->sha1, key, key_len);
+		return;
+	case TPM_ALG_SHA256:
+		hmac_sha256_init_usingrawkey(&ctx->sha256, key, key_len);
+		return;
+	case TPM_ALG_SHA384:
+		hmac_sha384_init_usingrawkey(&ctx->sha384, key, key_len);
+		return;
+	case TPM_ALG_SHA512:
+		hmac_sha512_init_usingrawkey(&ctx->sha512, key, key_len);
+		return;
+	}
+}
+
+static inline void tpm2_hmac_update(const u16 tpm_hash,
+				    union tpm2_hmac_ctx *ctx,
+				    const u8 *data, size_t len)
+{
+	switch (tpm_hash) {
+	case TPM_ALG_SHA1:
+		hmac_sha1_update(&ctx->sha1, data, len);
+		return;
+	case TPM_ALG_SHA256:
+		hmac_sha256_update(&ctx->sha256, data, len);
+		return;
+	case TPM_ALG_SHA384:
+		hmac_sha384_update(&ctx->sha384, data, len);
+		return;
+	case TPM_ALG_SHA512:
+		hmac_sha512_update(&ctx->sha512, data, len);
+		return;
+	}
+}
+
+static inline void tpm2_hmac_final(const u16 tpm_hash, union tpm2_hmac_ctx=
 *ctx,
+				   u8 *out)
+{
+	switch (tpm_hash) {
+	case TPM_ALG_SHA1:
+		hmac_sha1_final(&ctx->sha1, out);
+		return;
+	case TPM_ALG_SHA256:
+		hmac_sha256_final(&ctx->sha256, out);
+		return;
+	case TPM_ALG_SHA384:
+		hmac_sha384_final(&ctx->sha384, out);
+		return;
+	case TPM_ALG_SHA512:
+		hmac_sha512_final(&ctx->sha512, out);
+		return;
+	}
+}
+
+static inline void tpm2_hash_init(const u16 tpm_hash, union tpm2_hash_ctx =
*ctx)
+{
+	switch (tpm_hash) {
+	case TPM_ALG_SHA1:
+		sha1_init(&ctx->sha1);
+		return;
+	case TPM_ALG_SHA256:
+		sha256_init(&ctx->sha256);
+		return;
+	case TPM_ALG_SHA384:
+		sha384_init(&ctx->sha384);
+		return;
+	case TPM_ALG_SHA512:
+		sha512_init(&ctx->sha512);
+		return;
+	}
+}
+
+static inline void tpm2_hash_update(const u16 tpm_hash,
+				    union tpm2_hash_ctx *ctx,
+				    const u8 *data, size_t len)
+{
+	switch (tpm_hash) {
+	case TPM_ALG_SHA1:
+		sha1_update(&ctx->sha1, data, len);
+		return;
+	case TPM_ALG_SHA256:
+		sha256_update(&ctx->sha256, data, len);
+		return;
+	case TPM_ALG_SHA384:
+		sha384_update(&ctx->sha384, data, len);
+		return;
+	case TPM_ALG_SHA512:
+		sha512_update(&ctx->sha512, data, len);
+		return;
+	}
+}
+
+static inline void tpm2_hash_final(const u16 tpm_hash, union tpm2_hash_ctx=
 *ctx,
+				   u8 *out)
+{
+	switch (tpm_hash) {
+	case TPM_ALG_SHA1:
+		sha1_final(&ctx->sha1, out);
+		return;
+	case TPM_ALG_SHA256:
+		sha256_final(&ctx->sha256, out);
+		return;
+	case TPM_ALG_SHA384:
+		sha384_final(&ctx->sha384, out);
+		return;
+	case TPM_ALG_SHA512:
+		sha512_final(&ctx->sha512, out);
+		return;
+	}
+}
+
+#endif
--=20
2.51.3



