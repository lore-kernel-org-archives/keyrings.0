Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790233;
	b=dnHxiqcoWXMjfSSH8/qEgxMWpbj+A0mb/drEMQTbGgRWi+yz7Wf+mFsldOpUIQNk5cID
	 ia4qg5xBbTcqgru5CLwvOgBY07LxNI6nVv7McmTTOOPx8pKjF3g4v16jaKJLK+GpTTt1R
	 uWNRdxeyq/AhluQKI7vd6OdgpfDq4fQ2V6Ef97ZwgcfY7ejoRQpJE+I4bdTn+aWekAypS
	 BE8YZCfONBbd0VcZbHzmGYxTvDimaRKj5eKntbLwCxUooVWmEHZpzKKNy5CiCHTjzYdpF
	 Yf4c8VQVp2Z0Jm4JqelA9UdrfQkfh7dRq1zhyjdGVANvQqSsRKRzks6ETfB0sZoN5iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790233;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PiqjNSllHYgK9uy0KC8Z9wOmgCs0NAOfHDBnmawB/KA=;
	b=QqTRX6HkD6AbQS1nKiZa9jYyg19Aubl7KeqDHEK0lZOKaEqtHjkhczi4VfzubkpNn7i7
	 b6Z2WX8/duy0KroqLb4NK71COQud+aFHlznN8D1dcenmbfHiOtI0fHOv4xA0qSU17q+NE
	 ikHWUFPVSmQXXEkHEW+uQftGrgnlfXqzeUnX9Jfx0G8WJriqcXBCQoe8n6z+A8J3z0nSo
	 G/ROF2sdfw+Lgzdh3QKer9DwSBQe6/HQ2lhLeYnCsNmnuahwEOGUcJllH5Hbbp+xDNXES
	 GhIw0qUxGqHBiQQu6a8v2TwtjKeVEQNiI/Fo9N0M+3F8MnWDijQ5KWBeKQTz0ac2QGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jk4+xomc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06064606A31A;
	Sun, 20 Dec 2026 18:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jk4+xomc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E44581F000D9;
	Sun, 20 Dec 2026 18:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797790232;
	bh=PiqjNSllHYgK9uy0KC8Z9wOmgCs0NAOfHDBnmawB/KA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jk4+xomcTju/e7uwgW6kyAZUq0wqRA9DDeA3e+XfDHO+PIIKs2LAqWGdXVilGTdEN
	 1S8uK/5DaCUYzKOMhTxylBi8gpbCuPptjX9q8MHgoLA/kKkBpqaeUUJU4Ak0jhzYcy
	 zjfpXWlFlQduxBWJaVVoXVdwLUyRkbgJC7KRfhPY86Rb1JNlsCOl+XASHIPFPisEzu
	 wgvanMy8mH1KwdANNXwNSo/mvo2pDdF9Rf2tIls4+d1MF/L+ynJ/MPCOT7ANCGW2sR
	 L2H9YUNfuNPLbLXDeWBkB6pEX06kpdtLsObRKyDCOMpQH2YDWZpdwdSvHOflxfBPqa
	 yRgNQMD61F2LQ==
Message-ID: <sashiko-outbox-280595@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 7/9] pseries/plpks: add HCALLs for PKWM wrapping key
 life cycle management
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srish Srinivasan" <ssrish@linux.ibm.com>, keyrings@vger.kernel.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu, James.Bottomley@HansenPartnership.com, jarkko@kernel.org, zohar@linux.ibm.com, linux-security-module@vger.kernel.org, nayna@linux.ibm.com, rnsastry@linux.ibm.com
In-Reply-To: <20261220175139.503636-8-ssrish@linux.ibm.com>
References: <20261220175139.503636-1-ssrish@linux.ibm.com>
 <20261220175139.503636-8-ssrish@linux.ibm.com>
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
Date: Sun, 20 Dec 2026 18:10:31 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] pseries/plpks: 64KB order-4 alloc in
  plpks_is_wrapping_key_revoked()
- [Medium] pseries/plpks: missing flush confirmation on revoke and
  unrevoke
- [Low] pseries/plpks: plpks_get_object_labels() raw format and missing
  kvfree() doc
- [Low] pseries/plpks: data race on revokesupport in _plpks_get_config()
- [Low] pseries/plpks: _plpks_get_config() sets revokesupport before
  validation
- [Low] pseries/plpks: plpks_get_object_labels() churns and
  over-allocates buffers
--

commit 3d53f20c1fb0ce5cb15c494396da4c7de0316ab8
Author: Srish Srinivasan <ssrish@linux.ibm.com>

pseries/plpks: add HCALLs for PKWM wrapping key life cycle management

This commit adds wrappers for the H_PKS_REVOKE_OBJECT,
H_PKS_UNREVOKE_OBJECT, and H_PKS_GET_OBJECTLABELS HCALLs to revoke,
unrevoke, delete, and list PKWM wrapping keys in PLPKS.

> diff --git a/arch/powerpc/platforms/pseries/plpks.c b/arch/powerpc/platfo=
rms/pseries/plpks.c
> index d5adc563f71f0..e35cc805a1fe8 100644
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
that follow, and neither its error path nor pseries_plpks_init() clears
it if validation or plpks_gen_password() fails.  Callers of
plpks_revoke_wrapping_key() and plpks_unrevoke_wrapping_key() would then
pass the plpks_revoke_is_supported() guard and proceed into
construct_auth() with an uninitialized OS password.

[ ... ]

> @@ -910,6 +932,23 @@ bool plpks_wrapping_is_supported(void)
>  }
>  EXPORT_SYMBOL_GPL(plpks_wrapping_is_supported);
> =20
[ ... ]
> +bool plpks_revoke_is_supported(void)
> +{
> +	return revokesupport;
> +}
> +EXPORT_SYMBOL_GPL(plpks_revoke_is_supported);

[Severity: Low]
Is there a data race on revokesupport between _plpks_get_config() and
plpks_revoke_is_supported()?

_plpks_get_config() runs at runtime without locking whenever userspace
reads /sys/firmware/plpks/config/used_space via plpks_get_usedspace():

CPU0                              CPU1
used_space_show()
  plpks_get_usedspace()
    _plpks_get_config()
      revokesupport =3D ...;
                                  plpks_revoke_wrapping_key()
                                    plpks_revoke_is_supported()
                                      return revokesupport;  <-- data race

Setting revokesupport only during init or using WRITE_ONCE()/READ_ONCE()
would avoid KCSAN data-race warnings.

[ ... ]

> @@ -1205,6 +1244,492 @@ int plpks_unwrap_object(u8 **input_buf, u64 input=
_len, u8 **output_buf,
[ ... ]
> +	rc =3D plpar_hcall(H_PKS_REVOKE_OBJECT, retbuf, virt_to_phys(auth),
> +			 virt_to_phys(label), label->size, objrevokeflags);
> +
> +	pseries_status =3D rc;
> +	rc =3D pseries_status_to_err(rc);

[Severity: Medium]
Should plpks_revoke_wrapping_key() and plpks_unrevoke_wrapping_key() wait
for plpks_confirm_object_flushed() after H_SUCCESS?

All other persistent PLPKS mutators (plpks_signed_update_var(),
plpks_write_var(), plpks_remove_var(), and plpks_gen_wrapping_key())
confirm non-volatile flush completion before returning.  Without it, an
unexpected reboot or power loss could lose a revocation or unrevocation
and leave a revoked wrapping key active.

If H_PKS_REVOKE_OBJECT and H_PKS_UNREVOKE_OBJECT flush synchronously per
PAPR, documenting that in plpks.c and papr_hcalls.rst would make the
contract clear.  Otherwise, var->policy would need to be saved from
retbuf[0] before calling plpks_confirm_object_flushed() without
re-converting its errno via pseries_status_to_err().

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
Does calling plpks_read_var() here trigger an unnecessary 64KB order-4
allocation on every revocation check?

plpks_read_var() allocates kzalloc(maxobjsize, GFP_KERNEL) and wipes it
again in kfree_sensitive(), even though read_var.data is NULL and
H_PKS_READ_OBJECT returns -EPERM with only the 4-byte policy in
retbuf[1].  On PLPKS v3+ systems maxobjsize is 0xFFFF, which is an
order-4 allocation on CONFIG_PPC_4K_PAGES (exceeding
PAGE_ALLOC_COSTLY_ORDER) and 128KB of zeroing per query.

Under memory fragmentation this can stall or fail with -ENOMEM while
plpks_del_wrapping_key() holds plpks_wrapkey_lock.  Issuing
H_PKS_READ_OBJECT with a small scratch buffer when only the policy is
needed would avoid the large allocation.

[ ... ]

> +/**
> + * plpks_get_object_labels() - retrieve a list of object labels for the =
objects
> + * stored in the PLPKS
> + * @output_buf: buffer to be allocated to store the retrieved object lab=
els, to
> + * be freed by the caller
> + * @output_count: number of object labels retrieved
> + * @comp_prefix: component prefix string
> + * @os: OS value of the object label metadata
[ ... ]
> +int plpks_get_object_labels(u8 **output_buf, u64 *output_count,
> +			    char *comp_prefix, u8 os)

[Severity: Low]
Should plpks_get_object_labels() document kvfree() for @output_buf and
avoid exposing the raw hypervisor label format?

*output_buf is grown with kvrealloc(), which can return vmalloc memory
and requires kvfree(), unlike sibling plpks_wrap_object() and
plpks_unwrap_object() which use kzalloc() and kfree(); calling kfree()
on a vmalloc-backed buffer would corrupt memory or crash.

In addition, *output_buf contains raw length-prefixed hypervisor entries
embedding the file-private struct label_attr, while output_buf_offset is
discarded on return, leaving callers to parse internal wire metadata
without a total buffer length bound.  Returning parsed names (for
example via struct plpks_var_name_list) or returning the byte length and
documenting the record layout would make the exported API self-contained.

[ ... ]

> +	do {
> +		labels_buf =3D
> +			kzalloc(PLPKS_OBJLABEL_BUF_SIZE, GFP_KERNEL);
[ ... ]
> +			output_buf_len +=3D PLPKS_OBJLABEL_BUF_SIZE;
> +
> +			tmp_buf =3D kvrealloc(*output_buf, output_buf_len,
> +					    GFP_KERNEL);
[ ... ]
> +			kfree(labels_buf);
> +			labels_buf =3D NULL;
> +			labels_buf_offset =3D 0;
> +		}
> +	} while (rc =3D=3D -EAGAIN);

[Severity: Low]
Can labels_buf be allocated once outside the loop, and *output_buf grown
only when matching labels need space?

Each H_CONTINUE batch currently allocates and frees a fresh 4KB
labels_buf and unconditionally grows *output_buf by 4KB before filtering,
even when no labels match or unused capacity remains.  Once kvrealloc()
falls back to vmalloc, each linear 4KB growth triggers a full allocation,
memcpy of the entire buffer, and vfree(), resulting in O(K^2) copying
across K batches.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220175139.5036=
36-1-ssrish@linux.ibm.com?part=3D7
