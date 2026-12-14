Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216025;
	b=U65n6WkhfUFK49TNodN+rWSMxOfKi9iiNg17W4mvRkg0cWShMcIzt3WchdufwWqdCZpb
	 HJx/42AIEysnfUzy1inXF3x4KbsW7taGYGM/lpa0hUQAyZtHYNc0fBVDB6AmK2i/wScij
	 r2y9Id8DMGi0ovkgH3fVylbfZRFdYqILgIA+sJ1KLLISXRw8SBj5sNbeUY5en5JK3ZqeL
	 NNCo/FJ88skUQAamJ1ILqtNssze+u9fJvZEdT8TSBPHqPRtOkOdS7YMzwH27/VQ+yiiFJ
	 e/SQy072G1P29GuUXH8VnyS9iM3a3x7bzLtLTYZoBSDuq3nV7gdP3IURQqg2kgy5Dhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216025;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oaCH5HGA+1ndHXelgQhjdAnwak5HOQdQuMhyIdV3ISM=;
	b=exba0U+RgEJFNJtNeNaeh8LVTbfzl5ilWAEHJthazLnuIUbEQxmi7zW7svNdaiF1Z9Dt
	 +TtFRxaITQu+ropm2vATqge5Njnltp4aecym2TLFATnNd0rlZ8eKLmgR0Zu6LeWIlWlT0
	 RbATIAXjiscLjRC8qldB3LM1Pnrq2SL/LvMTtfN7czyAJUVMJayXYDLfcdLa3yK2TWqpN
	 ZmEpQeyPeTu/lFYahGYAldo6WYSihr+41c7fUp+N2U0Y+MRevpx0BR6cYuc+LhKVRVndu
	 s5htNB7gLjD+Y8tYREDA9cKH2tWny1KCqYpyMPhvMSZr+VG1BXeRTDHY6EJa+GWf2Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lFtPtz/F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111FA606A31D;
	Mon, 14 Dec 2026 02:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFtPtz/F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C353A1F01563;
	Mon, 14 Dec 2026 02:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216024;
	bh=oaCH5HGA+1ndHXelgQhjdAnwak5HOQdQuMhyIdV3ISM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lFtPtz/FawIXGwFq71CtRZDvVwB0OqDApnCSW1ff6EtJzo56y1HBmg/Zb8+LZ5Qen
	 uCHHkh7SFk3tn289EhjaOS+bL04wiE1LxJIaki1Sc2IV49pagr/KC9Vvia+exLicAp
	 2A9vD63wch1fmWhNYfWnv8EN57/GOJKKw28rFmOOnsJiMIBU4c5ncP2nJi8tLvPNTJ
	 b1PHkHsv5Zo/ERcVJBtQ7gd1q/KlwGq0MY8Y5vhi0ISlevSXezMBJEvm5eVH7Vz3as
	 5bafM5XnEsfp0ACeIyzGN5EzNYbeEb1sPv/swmzKFT3PtA82fIU67bl/90ditrNFT2
	 F68yy9HO2ECrw==
Message-ID: <sashiko-outbox-267689@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 28/32] KEYS: trusted: Make room for larger TPMKey
 policies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-security-module@vger.kernel.org, "Alec Brown" <alec.r.brown@oracle.com>, "Ard
 Biesheuvel" <ardb@kernel.org>, "Daniel P. Smith" <dpsmith@apertussolutions.com>, "David
 Howells" <dhowells@redhat.com>, "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "James Bottomley" <James.Bottomley@HansenPartnership.com>, "James
 Morris" <jmorris@namei.org>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Jonathan
 Corbet" <corbet@lwn.net>, "Jonathan McDowell" <noodles@meta.com>, "Justin
 Stitt" <justinstitt@google.com>, "Mimi Zohar" <zohar@linux.ibm.com>, "Paul
 Moore" <paul@paul-moore.com>, "Peter Huewe" <peterhuewe@gmx.de>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Roberto Sassu" <roberto.sassu@huawei.com>, "Ross
 Philipson" <ross.philipson@gmail.com>, "Serge E. Hallyn" <serge@hallyn.com>, "Shuah
 Khan" <skhan@linuxfoundation.org>
In-Reply-To: <20261214021420.1799762-29-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
 <20261214021420.1799762-29-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 02:40:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] keys: trusted: buffer overflow in trusted_pkwm_unseal() on
  2048-byte blobs
- [Medium] keys: trusted: 2048-byte blob array causes 4x slab and 3x
  quota regression
- [Medium] keys: tpm2_unseal_trusted() allocates 592-byte struct
  tpm2_policy on stack
--

commit d557a4b02c373d89cc697a73f00e6e93c5da6d00
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: trusted: Make room for larger TPMKey policies

This commit raises MAX_BLOB_SIZE to 2048 bytes when CONFIG_TRUSTED_KEYS_TPM
is enabled and increases TPM2_MAX_POLICY_COMMANDS from 8 to 24.

> diff --git a/include/keys/trusted-type.h b/include/keys/trusted-type.h
> index 13519b2967af2..8ee57c9f20227 100644
> --- a/include/keys/trusted-type.h
> +++ b/include/keys/trusted-type.h
> @@ -19,7 +19,10 @@
> =20
>  #define MIN_KEY_SIZE			32
>  #define MAX_KEY_SIZE			128
> -#if IS_ENABLED(CONFIG_TRUSTED_KEYS_PKWM)
> +#if IS_ENABLED(CONFIG_TRUSTED_KEYS_TPM)
> +/* Allow for eight SHA-512 PolicyOR branches and their digest list. */
> +#define MAX_BLOB_SIZE			2048
> +#elif IS_ENABLED(CONFIG_TRUSTED_KEYS_PKWM)
>  #define MAX_BLOB_SIZE			1152
>  #else
>  #define MAX_BLOB_SIZE                   512

[Severity: High]
Can raising MAX_BLOB_SIZE to 2048 overflow p->key in trusted_pkwm_unseal()
on kernels with both CONFIG_TRUSTED_KEYS_TPM and CONFIG_TRUSTED_KEYS_PKWM
enabled?

Previously, MAX_BLOB_SIZE was 1152 whenever CONFIG_TRUSTED_KEYS_PKWM was
enabled, which kept plpks_unwrap_object()'s output_len (input_len - 1024)
within MAX_KEY_SIZE (128).  With MAX_BLOB_SIZE at 2048, datablob_parse()
accepts blobs up to 2048 bytes and trusted_pkwm_unseal() copies the
unwrapped output without bounds checking:

security/keys/trusted-keys/trusted_pkwm.c:trusted_pkwm_unseal() {
    ...
	rc =3D plpks_unwrap_object(&input_buf, input_len, &output_buf,
				 &output_len);
	if (!rc) {
		memcpy(p->key, output_buf, output_len);
		p->key_len =3D output_len;
		dump_payload(p);
	}
    ...
}

Loading a wrapped PLPKS object whose plaintext exceeds 129 bytes (up to
1024 bytes) will overflow the 129-byte p->key array into p->blob or panic
under CONFIG_FORTIFY_SOURCE.  Checking p->blob_len and output_len against
MAX_KEY_SIZE in trusted_pkwm_unseal() would avoid this.

[Severity: Medium]
Does embedding a 2048-byte blob array in struct trusted_key_payload
regress slab usage and per-user key quotas for all trusted keys?

On 64-bit kernels, this grows sizeof(struct trusted_key_payload) from 672
bytes to 2208 bytes.  Because trusted_payload_alloc() unconditionally
reserves and allocates sizeof(*p), every trusted key across all backends
moves from kmalloc-1k to kmalloc-4k.

This also cuts the number of trusted keys an unprivileged user can hold
under the default 20000-byte key_quota_maxbytes from about 28 down to at
most 8.  Sizing the blob allocation dynamically to the actual blob_len
would avoid both regressions for smaller keys.

> diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/tr=
usted-keys/trusted_tpm2.c
> index ba667df6b11cc..c5c5659915820 100644
> --- a/security/keys/trusted-keys/trusted_tpm2.c
> +++ b/security/keys/trusted-keys/trusted_tpm2.c
> @@ -97,7 +97,7 @@ static int tpm2_key_encode(struct trusted_key_payload *=
payload,
>  	return work1 - payload->blob;
>  }
> =20
> -#define TPM2_MAX_POLICY_COMMANDS	8
> +#define TPM2_MAX_POLICY_COMMANDS	24
>  #define TPM2_MAX_POLICY_PCR_BANKS	16
>  #define TPM2_MAX_POLICY_PCR_SELECT	4

[Severity: Medium]
Does tripling TPM2_MAX_POLICY_COMMANDS make the stack-allocated
struct tpm2_policy in tpm2_unseal_trusted() too large?

This grows struct tpm2_policy from 208 to 592 bytes on 64-bit (144 to 400
on 32-bit).  Together with single-caller helpers tpm2_key_decode() ->
tpm2_policy_verify() -> tpm2_policy_step() (two 208-byte tcg_hash_ctx
locals and args[64]), live locals reach 1176 bytes (968 on 32-bit).

Under compiler inlining or KASAN, this risks -Wframe-larger-than warnings
and CONFIG_WERROR build failures, and keeps 592 bytes pinned on the stack
across TPM transmit calls.  Since tpm2_unseal_trusted() already runs in
GFP_KERNEL context, allocating policy on the heap with __free(kfree)
would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214021420.1799=
762-1-jarkko@kernel.org?part=3D28
