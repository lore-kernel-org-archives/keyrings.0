Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326453;
	b=g+m4QguZKvJQYcqQEFepXfyBtilSLK+AIPkrwQC9a89Bf1Yfwrra69O+BQlRC445r1Fa
	 Z0KbIeZfxdePdGHQ/iFE8QoWQyapB1AYbTfUceIhzN5kzmoIpvO25X2zPeLEvClXl926A
	 KNm08M7Fzb8rSL/oXKAhyXQjVE50kUrvl9DIPoHZQZvYozM+2zyoSyJu8sluafyBDhTRv
	 ticXwgXYKgL/lgVAwXGOgKKbjfqI7o+bkT0wbrxpfh7MzxEcnNFT2rXk8/M+Vvsj+I9BK
	 oFTWE693VuG+QhJ+bG0bPajpQsgp4GtK2J0w5IC7Sn/ysrgzJtbsR7z6CeEkAa38JQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326453;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/a3n8Lmvj2IsUqA6mzUch7u6jaj6meo5o/ymzJYsGx4=;
	b=Kd4Ymm1hTsmhaGBg8BF3Tc9rY+kk/rhiZwcVqHYLJ0HFGU+Zn3G6i6Vy1KVSn3wZNTDQ
	 juZMnSyBPolsh1KB9nuX2/l6ATlEUnV7Fl0vtQPf+Y18oD6qdyXbZBrgiwjt4AboKBOyS
	 LBHNbdNeye+V/I3GGY+wWtxQgLr3+y6aedbXjOoiMZu64047iKNZa5OD6T8sZYfHN6ij3
	 pVNekFAyj9EWXE4Sd2fhqWTHUcwTOg6EtUnxJBDYhyjVMKKj6Tr3Vn+MLowRBSVpGuRfs
	 wOtFxkmee6v3zlLg2vfUMxBhVvouMDkfd3MCuCv/yepVsaCb/Na6Hlh+EgEWiVkJH4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6crCzS9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A01606A31D;
	Tue, 15 Dec 2026 09:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6crCzS9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F376D1F00936;
	Tue, 15 Dec 2026 09:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326452;
	bh=/a3n8Lmvj2IsUqA6mzUch7u6jaj6meo5o/ymzJYsGx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b6crCzS9dWzFqkMdCe2e3DHYkZxppqpruHNQsOm5l6N1ez6Hf2g/49Ht6TZUK9dgD
	 yhxxtELvLJ+Qv/d+GIkvp2gx93PkIdPrYxzAuecDQ9wr0U6kDEOeh++/zaza5vzm7n
	 ijZhxO3IGM4fmp+936a6TTSpaVjyMD2thXv0SeSGyd0CenRghudAHnRfbNvXEKikkR
	 Ni+de20mOb/rMPZjmahZlrmKE28WtnF3Xo9APERxo9WoZj200+wOCA3JYTFvy9jM0C
	 GqT4PA1WSG/M+S1tkVF50hvt/YD0YrNQsTgtrbk6MmIrWDB18u/EromDIDHPvX4V/7
	 UWDZrcv3L+/Bw==
Message-ID: <sashiko-outbox-270292@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 7/9] pseries/plpks: add HCALLs for PKWM wrapping key
 life cycle management
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srish Srinivasan" <ssrish@linux.ibm.com>, keyrings@vger.kernel.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu, James.Bottomley@HansenPartnership.com, jarkko@kernel.org, zohar@linux.ibm.com, linux-security-module@vger.kernel.org, nayna@linux.ibm.com, rnsastry@linux.ibm.com
In-Reply-To: <20261215084516.445037-8-ssrish@linux.ibm.com>
References: <20261215084516.445037-1-ssrish@linux.ibm.com>
 <20261215084516.445037-8-ssrish@linux.ibm.com>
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
Date: Tue, 15 Dec 2026 09:20:51 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] pseries/plpks: missing flush confirmation on revoke and
  unrevoke
- [Medium] pseries/plpks: 64KB order-4 alloc in
  plpks_is_wrapping_key_revoked()
- [Low] pseries/plpks: plpks_get_object_labels() leaks raw format,
  returns count len
- [Low] pseries/plpks: plpks_get_object_labels() aborts on short OS
  object labels
- [Low] pseries/plpks: plpks_get_object_labels() lacks H_CONTINUE
  progress check
- [Low] pseries/plpks: plpks_get_object_labels() over-allocates and
  churns buffers
- [Low] pseries/plpks: _plpks_get_config() sets revokesupport before
  validation
- [Low] pseries/plpks: data race on revokesupport in _plpks_get_config()
--

commit 1b065aff58c72be2be1845e8c9a8cadf4e391dc7
Author: Srish Srinivasan <ssrish@linux.ibm.com>

pseries/plpks: add HCALLs for PKWM wrapping key life cycle management

This commit adds hypervisor call definitions and PLPKS wrapper functions
for revoking, unrevoking, deleting, and checking the revocation state of
PKWM wrapping keys, as well as retrieving object labels via
H_PKS_GET_OBJECTLABELS.

> diff --git a/arch/powerpc/include/asm/plpks.h b/arch/powerpc/include/asm/=
plpks.h
> index 8b2ffb27db5a6..707c9ce14365e 100644
> --- a/arch/powerpc/include/asm/plpks.h
> +++ b/arch/powerpc/include/asm/plpks.h
[ ... ]
> @@ -123,6 +124,20 @@ int plpks_wrap_object(u8 **input_buf, u64 input_len,=
 u16 wrap_flags,
> =20
>  int plpks_unwrap_object(u8 **input_buf, u64 input_len,
>  			u8 **output_buf, u64 *output_len);
> +
> +int plpks_revoke_wrapping_key(struct plpks_var *var);
> +
> +int plpks_unrevoke_wrapping_key(struct plpks_var *var);
> +
> +int plpks_del_wrapping_key(struct plpks_var *var);
> +
> +int plpks_is_wrapping_key_revoked(const struct plpks_var *var);
> +
> +int plpks_get_object_labels(u8 **output_buf, u64 *output_len,
> +			    char *comp_prefix);

[Severity: Low]
Should plpks_get_object_labels() avoid exposing the raw hypervisor wire
format and overloading output_len as an entry count?

In the sibling plpks_wrap_object() and plpks_unwrap_object() APIs,
output_len is a byte length, whereas plpks_get_object_labels() stores
the number of matching labels in output_len and discards
output_buf_offset.  Callers receive raw H_PKS_GET_OBJECTLABELS records
embedding the file-private struct label_attr without a byte-length bound
or documented layout.  Returning parsed entries (for example via struct
plpks_var_name_list) or exposing an explicit count and byte length would
keep the internal wire format inside plpks.c.

> diff --git a/arch/powerpc/platforms/pseries/plpks.c b/arch/powerpc/platfo=
rms/pseries/plpks.c
> index d5adc563f71f0..1338f264cce5f 100644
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
Does _plpks_get_config() leave revokesupport set to true if the
subsequent configuration validation checks fail?

When any validation check returns -EIO during pseries_plpks_init(),
initialization aborts before PLPKS is set up, yet
plpks_revoke_is_supported() still returns true and bypasses the support
gate in plpks_revoke_wrapping_key() and plpks_unrevoke_wrapping_key().
Assigning revokesupport only after validation succeeds avoids leaking
stale state on the error path.

[ ... ]

> @@ -910,6 +929,23 @@ bool plpks_wrapping_is_supported(void)
>  }
>  EXPORT_SYMBOL_GPL(plpks_wrapping_is_supported);
[ ... ]
> +bool plpks_revoke_is_supported(void)
> +{
> +	return revokesupport;
> +}

[Severity: Low]
Is there a data race on revokesupport between _plpks_get_config() and
plpks_revoke_is_supported()?

CPU0                                 CPU1
used_space_show()                    plpks_revoke_wrapping_key()
  plpks_get_usedspace()                plpks_revoke_is_supported()
    _plpks_get_config()                  return revokesupport;  <-- data ra=
ce
      revokesupport =3D ...;

_plpks_get_config() runs at runtime without locking whenever userspace
reads /sys/firmware/plpks/config/used_space, doing a plain store to
revokesupport concurrently with plain loads here.  Using
READ_ONCE()/WRITE_ONCE() or initializing capability flags only once at
boot avoids KCSAN data race reports.

[ ... ]

> @@ -1205,6 +1241,475 @@ int plpks_unwrap_object(u8 **input_buf, u64 input=
_len, u8 **output_buf,
[ ... ]
> +int plpks_revoke_wrapping_key(struct plpks_var *var)
> +{
[ ... ]
> +	rc =3D plpar_hcall(H_PKS_REVOKE_OBJECT, retbuf, virt_to_phys(auth),
> +			 virt_to_phys(label), label->size, objrevokeflags);
> +
> +	pseries_status =3D rc;
> +	rc =3D pseries_status_to_err(rc);

[Severity: Medium]
Should plpks_revoke_wrapping_key() and plpks_unrevoke_wrapping_key()
call plpks_confirm_object_flushed(label, auth) after the hcall succeeds?

Every other persistent object mutation in plpks.c
(plpks_signed_update_var(), plpks_write_var(), plpks_remove_var(), and
plpks_gen_wrapping_key()) waits for non-volatile flush confirmation via
plpks_confirm_object_flushed().  Returning immediately risks losing a
revocation or unrevocation across an unexpected crash or power loss
before the hypervisor finishes flushing the policy change.

Note that plpks_confirm_object_flushed() already returns a Linux errno,
so its return value should not be passed through pseries_status_to_err().

[ ... ]

> +int plpks_is_wrapping_key_revoked(const struct plpks_var *var)
> +{
[ ... ]
> +	rc =3D plpks_read_var(PLPKS_OS_OWNER, &read_var);

[Severity: Medium]
Can calling plpks_read_var() here trigger costly 64KB allocations and
unnecessary zeroing on every revocation check?

plpks_is_wrapping_key_revoked() only inspects the 4-byte policy returned
alongside -EPERM, yet plpks_read_var() unconditionally allocates
kzalloc(maxobjsize, GFP_KERNEL) and wipes it again in kfree_sensitive().
On PLPKS v3 systems with large object support, maxobjsize is 0xFFFF
(65,535 bytes), which is an order-4 allocation on CONFIG_PPC_4K_PAGES
(exceeding PAGE_ALLOC_COSTLY_ORDER) and can fail with -ENOMEM under
fragmentation, breaking wrapping key deletion.  Even with 64KB pages,
every check zeroes 128KB of memory unnecessarily.

Passing a small scratch buffer directly to H_PKS_READ_OBJECT when only
the policy is needed would avoid this.

[ ... ]

> +int plpks_get_object_labels(u8 **output_buf, u64 *output_len,
> +			    char *comp_prefix)
> +{
[ ... ]
> +			continuetoken =3D retbuf[1];
> +
> +			labels_count =3D retbuf[0];
> +			if (!labels_count) {
> +				kfree(labels_buf);
> +				labels_buf =3D NULL;
> +				/* H_CONTINUE with no labels cannot progress */
> +				if (rc =3D=3D -EAGAIN) {
> +					rc =3D -EIO;
> +					goto out_free_output_buf;
> +				}
> +				break;
> +			}

[Severity: Low]
Can plpks_get_object_labels() loop until memory exhaustion if H_CONTINUE
does not advance continuetoken?

The loop checks for labels_count =3D=3D 0 on H_CONTINUE, but overwrites
continuetoken with retbuf[1] without verifying that retbuf[1] is
non-zero and different from the previous token.  A non-conforming
hypervisor returning H_CONTINUE with labels_count > 0 and a zero or
repeated token would grow *output_buf via krealloc() on every iteration
until allocation fails or OOM is triggered.

[ ... ]

> +			output_buf_len +=3D PLPKS_OBJLABEL_BUF_SIZE;
> +
> +			tmp_buf =3D krealloc(*output_buf, output_buf_len,
> +					   GFP_KERNEL);

[Severity: Low]
Does plpks_get_object_labels() unnecessarily churn labels_buf and
over-allocate *output_buf?

labels_buf is allocated with kzalloc() and freed on every H_CONTINUE
iteration instead of being reused across the loop.  In addition,
*output_buf grows linearly by 4KB on every non-empty batch before prefix
filtering and is never shrunk when *output_len > 0; on a keystore with
many objects from other components, this wastes physically contiguous
kmalloc space and causes quadratic spare-byte zeroing in __do_krealloc()
when init_on_alloc is enabled.

Allocating labels_buf once before the loop and growing *output_buf only
when matching entries need space avoids both issues.

[ ... ]

> +				if (label_len < sizeof(struct label_attr) ||
> +				    labels_buf_offset + obj_label_entry_size >
> +				    PLPKS_OBJLABEL_BUF_SIZE) {
> +					rc =3D -EIO;
> +					goto out_free_labels_buf;
> +				}

[Severity: Low]
Should an OS-owned object with a label shorter than
sizeof(struct label_attr) be skipped rather than aborting the entire
enumeration?

H_PKS_GET_OBJECTLABELS returns all PLPKS_OS_OWNER objects, while struct
label_attr is a Linux-internal convention rather than a PAPR minimum
label length.  If any non-Linux or hypervisor-provisioned OS object has
a label shorter than 16 bytes, returning -EIO here discards all
previously matched labels.  Once the buffer bounds check passes,
advancing labels_buf_offset and continuing would skip non-matching short
labels cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084516.4450=
37-1-ssrish@linux.ibm.com?part=3D7
