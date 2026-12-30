Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589145;
	b=xOYsc+Hs4R4CQPYucokU9UFmGqmqS22aVYOn31y0I/Vr27/deZc54QhK9DKHxOyFyzaD
	 QlJPpvwaA/Xk/UVcLdmczr/x/VcqZuPJ1SG5fIFXuLks6yKNxCCCkLIMpnImkD/W98//d
	 4ohscluFiL4fPTqu4NEfl/ULkQdWk/qjnb+pTc0k9Mh9+oe+FvfVFnCuNOf+lus8HXqDJ
	 CUf10ZwHN10noT+hzdJG3SIa/nWOZNmxUaThXDNfcPTVevCZ4Lw8xlWFao8jArMOtuHT3
	 rRyzrugYc0xVPqTjBCn6f8+yzLlXZido9sCmNm6omuDznam9t8hZbil4Z2lKj1uB7GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pvYG/FJFyj/e7VVXl7TBaIh6uGn72GxTWWva3mirRUQ=;
	b=NCRzeHXmauXBg/jLBS/a1+SoTzybQViLpswJLR3Jq//PChRuUI70sXjZKCS/aJhu8nWA
	 83OsUDDVGTNVvGDCWt++EzAdWcGKwdHwvdObNJBLyMLn/Wlg3UXgGQxkMg9qyS9tcicdS
	 lCY5Bjr3wq2Qx65s9oEmEqdTxRSTEqxjSZZPBYzj07rssNft7lcLMeOvUzslFTKCYDylc
	 CsvFKOqATbmdDor26Fs+AYG9Ap5+IfY0D97AKgPd8V0VsKc5VdkUNphBXEfXStsrXjyIP
	 Wh1/gXUx1avJDIOJ4yCxEy6+UpuoviYrDlRSP4cUFNIe1OS7ImnXCLxag6zm1MBkdRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HY0kzibB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E62606A682
	for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 00:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HY0kzibB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB99B1F000D9;
	Wed, 30 Dec 2026 00:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798589144;
	bh=pvYG/FJFyj/e7VVXl7TBaIh6uGn72GxTWWva3mirRUQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HY0kzibBD9Me0Hd3dywJNvrVnSE5CbIs9tz2FYatfSIuJHidGIIUrxMq1WT/nPOWS
	 pvOswg7RQX9xo3aW2qSmPcp7Te43Ryrcw0OdTuuHM0P+vOgqN47UPaLxZtQQYhXPE/
	 ZKPJr+x0kXBzQyE0szu5gPzwHGX9/480gciR9uYa2FDROBaoBpKSp96sK2SAAMJmSJ
	 b/qVhpg3b1u7S2TaY7JZZatkCSzED5Pjyd3UlbGG0IxHWbWOmQndWrbNEgv0RQnmaJ
	 3kilNmZS+fjEe12QNs5Llgqaj1ZgWtECPgR2HYOCdj1RsWuMspppt0iw6DQ/iHwuEf
	 REnJ/IqjaDPGg==
Message-ID: <sashiko-outbox-292184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] keys, dns: reject dns_resolver keys not requested
 by the kernel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Titouan Ameline de Cadeville" <titouan.ameline@gmail.com>, "David
 Howells" <dhowells@redhat.com>, "Jarkko Sakkinen" <jarkko@kernel.org>, "Trond
 Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>
Cc: "Steve French" <sfrench@us.ibm.com>, "Jeff Layton" <jlayton@kernel.org>, "Wang
 Lei" <wang840925@gmail.com>, "Bryan Schumaker" <bjschuma@netapp.com>, "Benjamin
 Coddington" <bcodding@hammerspace.com>, "Thorsten Blum" <blum@kernel.org>, "Tim
 Bird" <tim.bird@sony.com>, "Yingjie Wang" <x-professor@outlook.com>, keyrings@vger.kernel.org, "BINAND
 Nicolas" <nibi8z@proton.me>, "Chuck Lever" <cel@kernel.org>
In-Reply-To: <20261229000331.333645-1-titouan.ameline@gmail.com>
References: <20261229000331.333645-1-titouan.ameline@gmail.com>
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
Date: Wed, 30 Dec 2026 00:05:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] keys, dns: missing Signed-off-by trailer in commit message
- [Low] dns_resolver: data race on dns_resolver_cache during
  init_dns_resolver()
--

commit 4dbcc500f241f15f245a64a147215068256086ad
Author: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>

> keys, dns: reject dns_resolver keys not requested by the kernel
>
> dns_query() requests dns_resolver keys while using the private
> dns_resolver_cache credentials, and the actual lookup is performed by
> /sbin/request-key, invoked via call_usermodehelper().  That helper always
> runs from a kernel worker thread, so it executes with init_nsproxy: the
> initial network namespace, regardless of which namespace the original
> caller is confined to.
>
> request_key(2) and add_key(2) let any unprivileged process create a key
> of this type directly, with an attacker-chosen description, since no
> ->vet_description() or ->request_key() hook restricts it.  The key type
> is marked KEY_TYPE_NET_DOMAIN, but that flag only scopes key lookup and
> caching per namespace; it does not confine the upcall itself.
>
> The combination lets a process that was placed in a network namespace of
> its own (CLONE_NEWNET, obtainable by an unprivileged user together with
> CLONE_NEWUSER) with no network devices of any kind, and which therefore
> cannot originate any traffic in its own namespace, still have the kernel
> perform the resolution helper in the initial namespace and read the
> result back through keyctl(KEYCTL_READ).  This defeats the isolation
> such a namespace is meant to provide, and can be used as a channel out
> of an otherwise network-less sandbox.
>
> Add a ->vet_description() hook that only accepts creation under
> dns_resolver_cache, as was done for cifs.spnego by commit 3da1fdf4efbc
> ("smb: client: reject userspace cifs.spnego descriptions").
>
> This is visible to userspace: request_key(2) and add_key(2) can no longer
> create dns_resolver keys, even with CAP_SYS_ADMIN, and fail with EPERM.
> That includes testing a request-key.conf rule by hand with keyctl.
>
> Fixes: 1a4240f4764a ("DNS: Separate out CIFS DNS Resolver code")
> Reported-by: BINAND Nicolas <nibi8z@proton.me>

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required for the
Developer's Certificate of Origin before it can be merged.

> diff --git a/net/dns_resolver/dns_key.c b/net/dns_resolver/dns_key.c
> index c12bf47d63636..68def1b7596e2 100644
> --- a/net/dns_resolver/dns_key.c
> +++ b/net/dns_resolver/dns_key.c

[ ... ]

> @@ -34,6 +35,13 @@ const struct cred *dns_resolver_cache;
> =20
>  #define	DNS_ERRORNO_OPTION	"dnserror"
> =20
> +static int dns_resolver_vet_description(const char *description)
> +{
> +	if (current_cred() !=3D dns_resolver_cache)
> +		return -EPERM;
> +	return 0;
> +}

[Severity: Low]
Can this plain read of dns_resolver_cache race with init_dns_resolver()
during module load?

When CONFIG_DNS_RESOLVER=3Dm, init_dns_resolver() publishes
key_type_dns_resolver via register_key_type() before storing
dns_resolver_cache =3D cred.  A concurrent add_key() can look up the type
and call dns_resolver_vet_description() while that store is in flight:

CPU0                              CPU1
init_dns_resolver()
  register_key_type(...)
    up_write(&key_types_sem)
                                  add_key("dns_resolver", ...)
                                    ...
                                    key_alloc()
                                      dns_resolver_vet_description()
                                        read dns_resolver_cache
  dns_resolver_cache =3D cred  <-- data race

This triggers a KCSAN data race report (though dns_resolver_cache is only
compared and not dereferenced).  Setting dns_resolver_cache =3D cred before
register_key_type() and clearing it on registration failure would order
the write before up_write(&key_types_sem) and eliminate the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229000331.3336=
45-1-titouan.ameline@gmail.com?part=3D1
