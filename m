Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502723;
	b=3EzAWa5s02e6AklUL/zvxR+tH41Yt3IAsuaTZ2pPsaxJOEl57vjMV4HHe0tEc6SM/VX5
	 PjJT6pnsHvd3lY7ca3PERfcNL2Ypg6+bxLI6MhqtCLHl4PeSQzYthFI02TQHUlzHZ/L/C
	 vYX+Tv8uyQoVZvZyVCe6GWlidd1wIiiZLnLuSLCSORYETXWmaV10XLl8OtGc5VzjgrSzm
	 sCquyV5FJcqZ3RbvTkr/9l1KVTMxX0qM1V6my6y3Yi51wOJ9tFtQEXOfHEW5mt0IYNLR/
	 PxOcS0+uPvp86gjjY9UAp/KbQ5/Wreb5BbcCHAcEXdUHbCrjjtSqUBsWAqe0HzeqTBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KJwP46N42kCDWrQgae/tNVgMmoXaRrzqpi/nRnDFZcI=;
	b=k3dtp71mVCUEIsUrjE13Z/To8nNd7ayB8kqB7qOf9nhHMoqOyAHo10o8sByzHpozadFa
	 zV2m4RjNM8PtCqp3oYCva1ve6TYkK06H219jNwQCNmE+8koAUoUyaShmCCcjZFrvnGCYw
	 DRGaa3xPbtQ+jNBNDcNtNjB0egGWOA2i0yshrFvdA7VQDPbwFWEKiJb3ssdr3NV+6VuSI
	 PY6XII7pMnkjOLMDnmsD4hVMn6AdriR7EX1jhfignAB/AQkGnfAHqTDX4nM+8EZ/rIHCK
	 Jb50BYq+ka6Yhipb/q/zVyaQcIaDIJXs73zCTiAtsg/qqCFKRZgoHBNdy9/YdfrNlXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WWZP3XhY;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC91606A682
	for <keyrings@vger.kernel.org>; Tue, 29 Dec 2026 00:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC91606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WWZP3XhY
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so53090935e9.0
        for <keyrings@vger.kernel.org>; Mon, 28 Dec 2026 16:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798502721; x=1799107521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KJwP46N42kCDWrQgae/tNVgMmoXaRrzqpi/nRnDFZcI=;
        b=WWZP3XhYmPXF7XU7aV3m+IWGZtVvyOsD3pch3R2mPYlyxtH9PD4gB2+wKGFIdnwspd
         ZyAdRftNKrlp8rNQJhw9euuPFjnpt58uoG7YJG6S9o9+LTapZS0j8BYAuYgOMbokJLiF
         dRT362t+juWwWuY24TD7CDlg1+MR3RlwX51Z1q537yHmyyuOb8zwdYkK18+26TtUeM8F
         K1tFSZtFRDKUFrOMPWcx1G4X3eLgn5FVWz3el3kzOK8DTg1857UejqbzZcu/UbTNWEec
         pppGYmZt6na8QUbRdUk0M/aK3H+bRntiuYgwSALOfAQOIoem6cXQWmaBsV6lNvGNaTN6
         D8yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798502721; x=1799107521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJwP46N42kCDWrQgae/tNVgMmoXaRrzqpi/nRnDFZcI=;
        b=K4lcV7Hx0RDamWBJRvM8rWZKvSkjbNQBkH7hvN/FzNQMx1R++yPuc8zkLZw09xZ9hB
         y/deYb+3Sk+Ke1ecr/crkKnC3yCrMjbGBE3N6r3wzlqttHIz/7qbPGlxFqcb+kUlavo4
         eKA1JJYsGw+xEglpskCcNZR2yZ2hTkvOSL3q65aKUVJ4v1VlwjK5p1gr5hx8w6ELEM0c
         vFoa7LGc0f16xmU7QptvoptwgLIpnkO/fOiTxclRXPEbHlTeJynLEB+KKirKGanOsstm
         sco8+jbrxn7zffS+AOFaiGKs0C4C82q4Gr55CVK8n00pNyFGnAPzdvtkE1G79QHlCErw
         1VLA==
X-Forwarded-Encrypted: i=1; AL+hErEfytF3SJTxxwcVpIIF0DkMAxQWCYHTgHPVJC6OSBtjpjgbHfJbSTKRXRYnMjz9Uhe0TgR1VejUXw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEpVJn9+W7YmoENqo7BxZCbgypDid3peQejbRkGc2cPF39IybP7
	WWdCaHuAdRQc1xt1kRzMrwZ8rj6eYlM4ZYaEX9K+nCqX9KrztNsqlUaN
X-Gm-Gg: AZFdTZcF2oSOyp/7Zbi28GQ0XTCQq0IEbYq0p7iNImzigWO7o8sf/qMZ+UHxJ0GOuI0
	y1MR7/P2J4oRMO6HVa4hz1XWorLcFq4TlT9p/2ikm6DKSEBPCHctjcUaC6xvXU9gX453d63ub+P
	aLY3IPgRbXLuYe0jjINhu/C9RHr/hHx9XfJBgqZdkx24IAhOi8DnyJRdro3XkYKrgYtNWbUKGhR
	mQhoxgEENjVh+vQu0smk/PluVl9vfvz+OMs+I1+++qYf8yjijPFinSNI3xd8h2o8JWNu8lIR4Zk
	TOQes3+RtV5Ac/wwPjS7DHsBiKNpfAF8O+bepWYCxr4RvdzyEzBqjQ1rxB2/b+e6S/OqvA3SNmY
	eCNP3LhR0KqzovRdaA0X3GwiOgTqsZefmlxgQ327awSB8y9/A6ub2UEbOSmZk1goz6DZhvn5jPj
	DqWVd2gp4Zu56Tcj8AKTA61lM2sXjdyJNhw653b6NJlX3x1j3uhRJtffFXydLbQq2PFs7K9xh4M
	6XnD9P0PsNrbvESsiuZ9syTA8bKX8LkqSnZOzQyYAzNmv1o/uevfvIwTI0tyzZj/89fz8fxwE1z
	Y204b3xSjIgCoRGveS2UQPTLV7bBJCZQKGQVYpNxbwminLN+hd/Xk3jjBEuqR040DOvy6z8jzke
	trE03b6Yede34lm1rD4ENBRVQKPvSZRpP+bo3nrk44wIvwXQR5r5+SMr4n68LffXP9Nqd
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id 5b1f17b1804b1-4bdcf8aa30bmr322599105e9.15.1798502721249;
        Mon, 28 Dec 2026 16:05:21 -0800 (PST)
Received: from nixos ([2a0d:e487:147e:96aa:d701:3718:7108:e89d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm510940235e9.3.2026.12.28.16.05.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:05:19 -0800 (PST)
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
Subject: [PATCH 1/2] keys, dns: reject dns_resolver keys not requested by the kernel
Date: Tue, 29 Dec 2026 01:03:09 +0100
Message-ID: <20261229000331.333645-1-titouan.ameline@gmail.com>
X-Mailer: git-send-email 2.51.2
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

