Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503419;
	b=uYeOsr3T/NXGqab5OeTMsx9i/QMxhCiKJTk3pTiNNC3+PxyijV88jrJIBMEZztDZgfrP
	 CbHOlNHh74rVeNlx6siZhANRBqyD1wlBBWXuCWvRQcLQnwbsCZ1LVdHUh1EX0sKfPgQPy
	 MWc44KrwVOLTH2HPHdq0W56tjnYRBtb2039hrrzOUFIgv19z3ZQGVy41RG8Lm5Y6oE9MR
	 WJQi06lTqssI5i//Vs8qnlpRCfnEG234B540uP41VOJZaohof6MB1ksXUJWwiYOVQcL8m
	 LxiDy5X+6PYx+nejTSk5A4F8/QqI/QEJ6i4jsK1JyAnNQLBXkNol7whrN0bsv8N2UFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jtLonIYeeh7PX2GYi5utvVhGDbx+7tb9tCOidF3bmlQ=;
	b=bo2g3Exw52QB/7MYQOGrX2iscIqpKz9lER6GsVRcQhXrp8uxZI580IgN5gZJUQtmS6FZ
	 xwNcoBDANWt/h6v+4zcIB5ssr+M3K9pAfboFlvu5w1qdg/suH0ROPK6RnlVZMHXX3D+/V
	 qVO68062s7QdDJOBqML8eAb76wUVxYg8Fmo9Q9H+mDHefL8WogU9KpCMmGgcJADGtIJh6
	 KyqsiTgzsBeiGsfLNA6xrUicNk/3ebx2AS2DI8EGZOYyU5wC+Qn8Rta7PZ2DLFE3WwGQ8
	 /6+aJo25TNEGtcOozxzm5c5lax3lwvhPElGX+/9k+j0+WivebPP5AzUDkQHax09PjGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UuaVSLoR;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1449C606A31F
	for <keyrings@vger.kernel.org>; Tue, 29 Dec 2026 00:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1449C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UuaVSLoR
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f16f23042fso534473f8f.0
        for <keyrings@vger.kernel.org>; Mon, 28 Dec 2026 16:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503417; x=1799108217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jtLonIYeeh7PX2GYi5utvVhGDbx+7tb9tCOidF3bmlQ=;
        b=UuaVSLoRG4ji+HCKEf02ppugSvRsvOWFGxs46P/krDKUajMtojHqB2SLdRPVxm119s
         KxuioHdZZKtoqPOvWbggdR5YwMgqE83IOVZCCIz1ojQWiuALJSwOBo5q1Fhccjvc3/C0
         dhTjUS9vOmpo+XWK6in1G8wfmfsyffUVlMOCtv3Y4wkAnoC8s2u6Wwin4UKLM9gMbAMC
         0+c5PedUY2o31y66JIz/dDEF8OWFiioOrn8O08qORDRCqVTsotzFvl3MMtZBb8EF+r61
         S0Oyz+Yc/cAgoJkEingHJgXDCCr1HHmkWwYg/k180xaoilNY1eRqrjVHpxzNyONHl1Eg
         fg/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503417; x=1799108217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jtLonIYeeh7PX2GYi5utvVhGDbx+7tb9tCOidF3bmlQ=;
        b=qQGJkoDMRyKWXttpl+x3cyg8u7v2MB+3EUgoKsiUGZ7P/jrDATrTD3ZjO2SN+f1frL
         qS4bRZkbKX2L557SO9YJge8qiR/LXc/Lry86EFY+1EkSgF2R2Lps4d5XKNiNdflz/7Wg
         wRjd1fibaZQq4v/Ze4kVS/6clIdHE4WzTVZsN4t7dDAXykCHvU6uR459mBRsoxcn19kV
         Ox8AymBH9ldktKHDba4x8VtSiRzuo2q6vAV+/2GgurkJf/gZxFhpEZO/zrojxmx8yWXz
         tIYaRxC/5iX7AEmw/7Mu2QyLVIGM6J8MlNisT7B6OQsDO7eR81Gvowsdks+EyNGXJ72y
         ihCA==
X-Forwarded-Encrypted: i=1; AL+hErGU1RfzKK7GKFCiwJ0K2Ju+va6zw0NZNmlKbEiuNTkaPpjMusX2iXIOfzoA2tO12ADmah2TfPgP8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEn5+eVsc7kIE8O5OseavhcRXgHxGVYRFIlZEPfp2oITePpGmyc
	lnWqSrqXJzGfRNYammFb6aMPulWmsDtlOfJvjHjH1Zxg3N5LCuYue6YO
X-Gm-Gg: AZFdTZfkwO19yzuU4OREw4QiwJnaw43oNvaPcgjPWsl0z3cBv2tBayZH77hU3ZmDoks
	Bt0l71ZVAth4UvoJahs57LbwZikVGj4oA99ULYf0AZnTNjSmb884soba3ThIcPf1EcYZwW9Wr5C
	Ti1UNOGySlZ/p/uB3goBH9mmRP1JvEeZzSgMMmBBJBRM0CAs11OgfzLY69GAc6ZoT0zc9rPYIzY
	36Ld90TKkyZS0ez2A+Ac5xGza407KCs/cEqXckXlO894a82VshrKIKwBuyS17Szy39QhvyyYBgT
	FkHP1ospCj7ovf8Gm2Z+aSqT/lDd1v9gu1TZSPsjsou8SnotVLwJ+gcYeKA469PUf67J1QbKg5Y
	alE06a2ZDmELyDaPxUqplUc+AfoCx85cYDYnGyAjyN40wcomiNg0F4pFCH+l614dM87/MvCPgLv
	mOF2TAbfPaBi1yx0gkSGlNHq2/Zsqu+m0bYsHTe5cOAPfVVtKMGVdxrpJACrcsV31RcSCRGlgOt
	e7U66NSNIqeVn+bU6tphGsXI+1+GiP/G/0sit06/6vgdww8znYhiMnVQIxMJbv5pOzxhDcSmYnB
	VVmFA5w6xFaqTfYxSG7yNDUMwb0+jqw3RI9pAydrQZBnDzdFG1jazy1B/g/wIEO2wZqSgIDYhHW
	zkB+vuvRX1N3hlW4SEYwG1AZRwlDkexPrJb+0IcZORMdR+A==
X-Received: by 2002:a5d:5c81:0:b0:4f1:515f:9a24 with SMTP id ffacd0b85a97d-4f1515f9cb7mr19038893f8f.50.1798503417384;
        Mon, 28 Dec 2026 16:16:57 -0800 (PST)
Received: from nixos ([2a0d:e487:147e:96aa:d701:3718:7108:e89d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm21211580f8f.4.2026.12.28.16.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:16:55 -0800 (PST)
From: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Steve French <sfrench@us.ibm.com>,
	Jeff Layton <jlayton@kernel.org>,
	Wang Lei <wang840925@gmail.com>,
	Bryan Schumaker <bjschuma@netapp.com>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Thorsten Blum <blum@kernel.org>,
	Tim Bird <tim.bird@sony.com>,
	Yingjie Wang <x-professor@outlook.com>,
	keyrings@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	Titouan Ameline de Cadeville <titouan.ameline@gmail.com>,
	BINAND Nicolas <nibi8z@proton.me>
Subject: [PATCH v2 1/2] keys, dns: reject dns_resolver keys not requested by the kernel
Date: Tue, 29 Dec 2026 01:16:37 +0100
Message-ID: <20261229001646.338502-1-titouan.ameline@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261229000331.333645-1-titouan.ameline@gmail.com>
References: <20261229000331.333645-1-titouan.ameline@gmail.com>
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

dns_query() requests dns_resolver keys while using the private
dns_resolver_cache credentials, and the actual lookup is performed by
/sbin/request-key, invoked via call_usermodehelper().  That helper always
runs from a kernel worker thread, so it executes with init_nsproxy: the
initial network namespace, regardless of which namespace the original
caller is confined to.

request_key(2) and add_key(2) let any unprivileged process create a key
of this type directly, with an attacker-chosen description, since no
->vet_description() or ->request_key() hook restricts it.  The key type
is marked KEY_TYPE_NET_DOMAIN, but that flag only scopes key lookup and
caching per namespace; it does not confine the upcall itself.

The combination lets a process that was placed in a network namespace of
its own (CLONE_NEWNET, obtainable by an unprivileged user together with
CLONE_NEWUSER) with no network devices of any kind, and which therefore
cannot originate any traffic in its own namespace, still have the kernel
perform the resolution helper in the initial namespace and read the
result back through keyctl(KEYCTL_READ).  This defeats the isolation
such a namespace is meant to provide, and can be used as a channel out
of an otherwise network-less sandbox.

Add a ->vet_description() hook that only accepts creation under
dns_resolver_cache, as was done for cifs.spnego by commit 3da1fdf4efbc
("smb: client: reject userspace cifs.spnego descriptions").

This is visible to userspace: request_key(2) and add_key(2) can no longer
create dns_resolver keys, even with CAP_SYS_ADMIN, and fail with EPERM.
That includes testing a request-key.conf rule by hand with keyctl.

Fixes: 1a4240f4764a ("DNS: Separate out CIFS DNS Resolver code")
Reported-by: BINAND Nicolas <nibi8z@proton.me>
Signed-off-by: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
---
 net/dns_resolver/dns_key.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/dns_resolver/dns_key.c b/net/dns_resolver/dns_key.c
index c12bf47d6363..68def1b7596e 100644
--- a/net/dns_resolver/dns_key.c
+++ b/net/dns_resolver/dns_key.c
@@ -14,6 +14,7 @@
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/kernel.h>
+#include <linux/cred.h>
 #include <linux/keyctl.h>
 #include <linux/err.h>
 #include <linux/seq_file.h>
@@ -34,6 +35,13 @@ const struct cred *dns_resolver_cache;
 
 #define	DNS_ERRORNO_OPTION	"dnserror"
 
+static int dns_resolver_vet_description(const char *description)
+{
+	if (current_cred() != dns_resolver_cache)
+		return -EPERM;
+	return 0;
+}
+
 /*
  * Preparse instantiation data for a dns_resolver key.
  *
@@ -309,6 +317,7 @@ static long dns_resolver_read(const struct key *key,
 struct key_type key_type_dns_resolver = {
 	.name		= "dns_resolver",
 	.flags		= KEY_TYPE_NET_DOMAIN | KEY_TYPE_INSTANT_REAP,
+	.vet_description = dns_resolver_vet_description,
 	.preparse	= dns_resolver_preparse,
 	.free_preparse	= dns_resolver_free_preparse,
 	.instantiate	= generic_key_instantiate,
-- 
2.51.2

