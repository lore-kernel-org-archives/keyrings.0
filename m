Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422211;
	b=cYrCXeyXgk74h7rfOWhZhsdi9T3wtov9GMLK/9eKDbRsvoYHNJ/F7ehuwO64gw9YyPDV
	 wmPHZlnwiIaxZoWSgPBq14gKyOKSpcRAJU+re8LurPMPtRZSacd41LFXfE9ofrK8eeQ31
	 HLFHERfl5zfSfnqpDGlW83K6a/r5UOZisPQLaNNOjx7TMJlsrIvb8l+OgXQxOnXM1JYPj
	 aYoVBhy70Wm2rlZcRsKYiygtlp/j2BItwyezM2PWSlU/L1vWsid0ORVqmtMX+tkitPruo
	 SZPMle/yAspQn8hkrXJOMTyuSn11Z8ZYRwm/yErwcy8RBCYUTb+6eEZgavXYXV8ihkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422211;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1gHHnwFXRfzqHKjKVvWazIyPkhgr04kqj4orY7+X1dw=;
	b=5ttMd96w1kCx5U0XI34XIfWgsTrcCmvwpnbrYP6WTmCpej5uoSy+HRrJw8t6CrzVFtAH
	 rkeBUrpI04VblXw7MgQD+l6fdUgab1sCgsJDyqXJ1U9atKaF/hwf7wwEuZd5kF3mlWa2k
	 +V7UwU6KjUA9WM0Jrc50ziFHPUNMPIBGfRQQEt4U4JElZRg7BpmBtPI5rCplnP7HLhp6g
	 V/FaJLNdb8ry3uyxdMjCYotrsmDefFzoJDT/tMPZgc+0BuozZK9o9OWHnARxA2FH5afd/
	 CCJ4t/z3Pcqn/6DGvdtVraNDcRVz6kT+IJOjbLBt8jx6Cg/LLQzn8hRpBJAN+tIE7Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKa3ndUT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEE4606A31D;
	Wed, 16 Dec 2026 11:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKa3ndUT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56A741F01565;
	Wed, 16 Dec 2026 11:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422211;
	bh=1gHHnwFXRfzqHKjKVvWazIyPkhgr04kqj4orY7+X1dw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VKa3ndUTJ16LDwvs8dr2fK7wlrqbSWZJ5BxsuF/IibxhK1iFP7tm9Cd5VzETPeVCA
	 M2XNAtqWzFPQxeg+8EyT8ZVfYHdyBy9z7mOBU4bSB+2F85DC6HxvePQ96J+H4ZYHYF
	 BISH8/oAK3cNf9Hx86R1tUvvz0wirw2kh1mfVb2sqO+PWQ3xNrz5l7BQtAa6z272hR
	 +M+S465HATxgNDNsno4kC48Qa2BLx/k3nIfjrFzfXCo0cXinfOIS7FrWy7UNPV36QN
	 Vpgj+Hg+bc4gzlgcank3pGDkifknxnc/fyuHVv1cFGbyzNwSn4lIHEnCXCu5M/TTRf
	 LovMWxkT0Bbxg==
Message-ID: <sashiko-outbox-272954@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 7/9] pseries/plpks: add HCALLs for PKWM wrapping key
 life cycle management
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srish Srinivasan" <ssrish@linux.ibm.com>, keyrings@vger.kernel.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu, James.Bottomley@HansenPartnership.com, jarkko@kernel.org, zohar@linux.ibm.com, linux-security-module@vger.kernel.org, nayna@linux.ibm.com, rnsastry@linux.ibm.com
In-Reply-To: <20261216105019.981823-8-ssrish@linux.ibm.com>
References: <20261216105019.981823-1-ssrish@linux.ibm.com>
 <20261216105019.981823-8-ssrish@linux.ibm.com>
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
Date: Wed, 16 Dec 2026 11:56:49 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] pseries/plpks: 64KB order-4 alloc in
  plpks_is_wrapping_key_revoked()
- [Medium] pseries/plpks: missing flush confirmation on revoke and
  unrevoke
- [Low] pseries/plpks: plpks_get_object_labels() leaks raw format
  without byte length
- [Low] pseries/plpks: _plpks_get_config() sets revokesupport before
  validation
- [Low] pseries/plpks: data race on revokesupport in _plpks_get_config()
- [Low] pseries/plpks: plpks_get_object_labels() churns and
  over-allocates buffers
- [Low] pseries/plpks: undisclosed removal of wrapping key check in
  plpks_read_var()
--

commit e71fe3b53ed30c84fdd6e0f63e2862ffd825cea5
Author: Srish Srinivasan <ssrish@linux.ibm.com>

pseries/plpks: add HCALLs for PKWM wrapping key life cycle management

This commit adds support for H_PKS_REVOKE_OBJECT, H_PKS_UNREVOKE_OBJECT,
and H_PKS_GET_OBJECTLABELS along with kernel APIs to revoke, unrevoke,
delete, query revocation status, and list labels for PKWM wrapping keys.

> diff --git a/arch/powerpc/include/asm/plpks.h b/arch/powerpc/include/asm/=
plpks.h
> index 8b2ffb27db5a6..8259ca405639a 100644
> --- a/arch/powerpc/include/asm/plpks.h
> +++ b/arch/powerpc/include/asm/plpks.h

[ ... ]

> +int plpks_get_object_labels(u8 **output_buf, u64 *output_count,
> +			    char *comp_prefix);

[Severity: Low]
Should plpks_get_object_labels() return parsed label names or at least
an explicit output byte length instead of raw hypervisor records?

Each entry copied into *output_buf is in the raw H_PKS_GET_OBJECTLABELS
wire format (a 2-byte big-endian length followed by the file-private
struct label_attr header and the name), and output_buf_offset is
discarded before returning.  Callers have to open-code wire decoding
and skip internal label metadata without a total byte-length bound.
Returning structured entries such as struct plpks_var_name_list, or
documenting the wire format alongside an output byte length, would keep
the internal layout encapsulated in plpks.c.

> diff --git a/arch/powerpc/platforms/pseries/plpks.c b/arch/powerpc/platfo=
rms/pseries/plpks.c
> index d5adc563f71f0..26105b7573bcd 100644
> --- a/arch/powerpc/platforms/pseries/plpks.c
> +++ b/arch/powerpc/platforms/pseries/plpks.c

[ ... ]

> @@ -315,6 +336,7 @@ static int _plpks_get_config(void)
>  	signedupdatealgorithms =3D be64_to_cpu(config->signedupdatealgorithms);
>  	wrappingfeatures =3D be64_to_cpu(config->wrappingfeatures);
>  	wrapsupport =3D config->flags & PPC_BIT8(PLPKS_WRAP_INTERFACE_BIT);
> +	revokesupport =3D config->flags & PPC_BIT8(PLPKS_REVOKE_INTERFACE_BIT);
> =20
>  	// Validate that the numbers we get back match the requirements of the =
spec
>  	if (maxpwsize < 32) {

[Severity: Low]
Can revokesupport stay true if PLPKS initialization fails?

_plpks_get_config() sets revokesupport before the spec validation checks
that follow, and neither the error path nor pseries_plpks_init() on a
plpks_gen_password() failure clears it.  Later callers of
plpks_revoke_wrapping_key() or plpks_unrevoke_wrapping_key() would then
bypass the !plpks_revoke_is_supported() -ENXIO guard and proceed into
construct_auth() with an uninitialized ospassword.

[ ... ]

> @@ -838,9 +860,6 @@ static int plpks_read_var(u8 consumer, struct plpks_v=
ar *var)
>  	if (var->namelen > PLPKS_MAX_NAME_SIZE)
>  		return -EINVAL;
> =20
> -	if (var->policy & PLPKS_WRAPPINGKEY)
> -		return -EPERM;
> -
>  	auth =3D construct_auth(consumer);
>  	if (IS_ERR(auth))
>  		return PTR_ERR(auth);

[Severity: Low]
Was removing the PLPKS_WRAPPINGKEY check from plpks_read_var()
intentional?

The commit message does not mention this change, which reverses commit
0d0eafedcaf4 ("pseries/plpks: fix error code for wrapping key reads").
plpks_is_wrapping_key_revoked() passes a zero-initialized local
read_var, so it does not trigger this check, and no other in-tree caller
needs it removed.  If the removal is intended, it should be explained in
the commit message or split out; otherwise it can be dropped.

[ ... ]

> +bool plpks_revoke_is_supported(void)
> +{
> +	return revokesupport;
> +}
> +EXPORT_SYMBOL_GPL(plpks_revoke_is_supported);

[Severity: Low]
Is there a data race on revokesupport when
/sys/firmware/plpks/config/used_space is read concurrently with a revoke
or unrevoke operation?

CPU0                              CPU1
used_space_show()
  plpks_get_usedspace()
    _plpks_get_config()
      revokesupport =3D ...         plpks_revoke_wrapping_key()
                                    plpks_revoke_is_supported()
                                      return revokesupport;  <-- data race

Both are plain unlocked accesses to the shared global, which will
trigger KCSAN warnings.  Setting revokesupport once at init time or
using READ_ONCE()/WRITE_ONCE() would avoid the race.

[ ... ]

> +	rc =3D plpar_hcall(H_PKS_REVOKE_OBJECT, retbuf, virt_to_phys(auth),
> +			 virt_to_phys(label), label->size, objrevokeflags);
> +
> +	pseries_status =3D rc;
> +	rc =3D pseries_status_to_err(rc);
> +
> +	if (rc) {
> +		pr_err("H_PKS_REVOKE_OBJECT failed. pseries_status=3D%d, rc=3D%d\n",
> +		       pseries_status, rc);
> +	}
> +
> +	if (!rc || (rc =3D=3D -EPERM && retbuf[0]))
> +		var->policy =3D (u32)retbuf[0];

[Severity: Medium]
Do plpks_revoke_wrapping_key() and plpks_unrevoke_wrapping_key() need to
call plpks_confirm_object_flushed() before returning success?

Every other persistent object mutator in plpks.c
(plpks_signed_update_var(), plpks_write_var(), plpks_remove_var(), and
plpks_gen_wrapping_key()) waits for flush confirmation via
plpks_confirm_object_flushed().  If PowerVM flushes policy changes
asynchronously like those operations, a crash or power loss before flush
completion could lose a revocation and leave a revoked wrapping key
active.

If H_PKS_REVOKE_OBJECT and H_PKS_UNREVOKE_OBJECT flush synchronously per
PAPR, that guarantee should be documented here and in papr_hcalls.rst.
If flush confirmation is added, var->policy will need to be captured
from retbuf[0] before polling, without running the flush errno through
pseries_status_to_err() again.

[ ... ]

> +int plpks_is_wrapping_key_revoked(const struct plpks_var *var)
> +{
> +	struct plpks_var read_var =3D { 0 };
> +	int rc;
> +
> +	if (!var || !var->name || !var->namelen)
> +		return -EINVAL;
> +
> +	read_var.component =3D PLPKS_WRAPKEY_COMPONENT;
> +	read_var.name =3D var->name;
> +	read_var.namelen =3D var->namelen;
> +	read_var.os =3D var->os;
> +
> +	rc =3D plpks_read_var(PLPKS_OS_OWNER, &read_var);

[Severity: Medium]
Does calling plpks_read_var() here cause an unnecessary 64KB order-4
allocation on every revocation check?

plpks_read_var() unconditionally allocates maxobjsize bytes with
kzalloc() and wipes the buffer a second time via kfree_sensitive(), even
though read_var.data is NULL and H_PKS_READ_OBJECT only returns a 4-byte
policy on -EPERM.  On PLPKS v3+ systems where maxobjsize is 0xFFFF, that
is a 64KB allocation (order-4 on CONFIG_PPC_4K_PAGES, above
PAGE_ALLOC_COSTLY_ORDER) and 128KB of zeroing on every check, including
under plpks_wrapkey_lock in plpks_del_wrapping_key().

Under memory fragmentation this can stall in reclaim/compaction or fail
with -ENOMEM, breaking revocation queries and key deletion.  Issuing
H_PKS_READ_OBJECT with a small scratch buffer when only the policy is
needed would avoid the costly allocation.

[ ... ]

> +	do {
> +		labels_buf =3D
> +			kzalloc(PLPKS_OBJLABEL_BUF_SIZE, GFP_KERNEL);
> +
> +		if (!labels_buf) {
> +			rc =3D -ENOMEM;
> +			goto out_free_output_buf;
> +		}

[ ... ]

> +			output_buf_len +=3D PLPKS_OBJLABEL_BUF_SIZE;
> +
> +			tmp_buf =3D krealloc(*output_buf, output_buf_len,
> +					   GFP_KERNEL);

[Severity: Low]
Can plpks_get_object_labels() reuse labels_buf across H_CONTINUE
iterations and grow *output_buf only when needed?

Right now each iteration allocates and frees a 4KB labels_buf, and
unconditionally grows physically contiguous *output_buf by 4KB before
filtering by comp_prefix, without checking unused capacity or shrinking
*output_buf at the end when *output_count is non-zero.  On keystores
with many objects from other components, this can push *output_buf past
PAGE_ALLOC_COSTLY_ORDER (32KB on 4K pages) and cause O(B^2) spare-byte
zeroing in __do_krealloc() under init_on_alloc=3D1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216105019.9818=
23-1-ssrish@linux.ibm.com?part=3D7
