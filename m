Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503423;
	b=J5z5fJ5Jt06S9Y+W1tduPBechLGe/hXGXDfEc9zkolAvRfiHyFMStaskidUUt7GXjsQz
	 8nRfxhz1S7h+Sco94zq0zQcgx8/juz3WF74E6VXQspXnmlvLWT6GUcm3IuUm6HcjFog+H
	 t98HttDUPjt0emTRGHjhd+5Upk0OTiTXL0zJLJsrhAVSAKoVtupNDj937R0qUWw2JVdmE
	 EXWzuj/B9PnbLL4ihMZ/YLQG4tV10jzph2MNEYP6Cm+YBlpuFGf7IfZXwq3WJou7c2PKn
	 lC5qXzFiP+c/SJwRyJX50rC0X44BzPaZIWIVqsbMcN3NKAjZCMld5qZQp0b012qfRGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sZCJmG+FZkX6aIijNS/O4DSC7G+EBtRVVjnjlusVLqg=;
	b=Um2CzQiywgsvj5sxtasskacEfPcGGAkL+ezMuchmHeIlg6BndofI5XDLmYAvxWKV/jEt
	 GwANup2XwoV0pacllV/LPVIxJcr96LFKcvy9UwLXEWe7burg9GbUG3ST5ZyvQRJgRRja+
	 1w+sl7/CslIAjBaTDFQe951g/yJj8EL5KZFBobBipZmoukc3YMLDqz7wggC4Goe363yl5
	 zpL8HbfRZ86ly9fGhijcH21RgGiHBGGC1b4M9mVoWJBLW/0DGD5QYaZeajStxzcuujjxG
	 b51ABpVDBmDT/hlRljlxAHtQQubRu9cyojJShU+y9gtbhDsry0dKqNgzeGx+ly40MZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHdqTwe3;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30EC606A330
	for <keyrings@vger.kernel.org>; Tue, 29 Dec 2026 00:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D30EC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHdqTwe3
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so39404585e9.0
        for <keyrings@vger.kernel.org>; Mon, 28 Dec 2026 16:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503421; x=1799108221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZCJmG+FZkX6aIijNS/O4DSC7G+EBtRVVjnjlusVLqg=;
        b=NHdqTwe37pV9GdsEz8E0NC9r0CoYOadWohBeCMWvKNHb2dcprsNjbV8w8XmyaoTy4a
         X6SgJ4W2U3kIXGHPMG5PcvakWMT2h7WoFBTSGkit3pvblviFQIi0J+h8NEZ/wYYH5TDH
         PU9vHQkGghUq52fbXvIp75XQeeoF67U/AR8tLnW4f1+x7bCLV0fBY7RjxreYB3xfa05B
         XzFlgI6f1PaXt8tZ6nxE9qtxzImUwLH66HGW9cUBXDJCACMsQK7rEmodlJ39UDqcpP8Z
         SbCX8d5hwIM0b5oUUs3zawfm+SGBWoapTN/QaN2KdrSB1jcMGn6lMdShgRPp9Qnz9Onb
         Esvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503421; x=1799108221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sZCJmG+FZkX6aIijNS/O4DSC7G+EBtRVVjnjlusVLqg=;
        b=cB7aqohb85ug4wGaTjRfgY8ifdOWDC/hWBKljX9xHiIECjs8Lk08rKobZm4Vfu0fMx
         lJkfVWqQ9wg9a0cTu3pc/jsYJZytHAfrwxHwjZaLHEBy5b0rntjR9l4Q8wE9kqvNCxLm
         Knlw676EIkeYWaf3PULP+IiYuN54krJtUbxeRrD/b+AL7hHcx0JyPG9hIGs+3jbZc99F
         f1mqvj0THxCklBRdBvXXpCRAsk7gIcyxctOinwEGqsSdSF+HZBWfmaX4YQguUTAuN3CY
         l1R+mKOFZz3Il+ZGmdtVEJsoIsHlgty9w34ReUicewSIOSWO5dIX0+vFC37Q0te6Oe18
         /Awg==
X-Forwarded-Encrypted: i=1; AL+hErFeh7Jo44ZGZWsbU5/1TYMRcOh92c/hpoAVXOcuHciEVnA4StAwSoACBkcDy0qzxh2mc3DJR/OLqA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQomD++LSYPkl6d6gise8CFZmHZR8Q6Dfxi53h9Gh7EkO/QpE0
	1K1xKEEl9R8qq5vsRlK8ph8z6CPGlYKok83BEpKb1wF40m8X0IwLB0V3
X-Gm-Gg: AZFdTZfWOzws8xtcf2EuZZK5tMd/0b0+in8Qv/tbaC0y0xJHrbnreZyEngbgwrRTFB2
	JpUYQcnz/0tDltXR7h/KVQs3xKcvU8xvH5nso+oJlIq2jKGa9QvnN6F8GRm8HaXBZxf6UHA+Yko
	zrVB5nCnySWOQzY7iejV3hLbINbQwUI4zooUrfe7sB1WT6SnnrKBNh4Z27dBJmW61Xo7sm0Ps4N
	JFZVqTpU9zHktldfbYb8VP4xwMrMEhGFyf+HWtT9dzn1Zl51vaa3PEwpTNY0j+cDTuyXuWdYkN/
	ALJCN7VTwPaFQblLNHlXP82ctVRB+Oe8TDaST9tJIPnnj3vhFK/W/hRMNlExjeCXYwLaB5JXEtA
	L3TdVb9M/gOhQVaK7hBZ8Je9AvdtPN8t7SSYjMIycmxtE0ZOS0mZx3Y2NP4/ulas8NMi9+8tMXL
	NC9fTTVOwVxbEfUlpq7vx9vcWa1LZfn0NTpATvYG7UkjRvSJiDMOhPg+2nhmcoiPNe+lf6dXcOk
	ILVrSdzWFFYz8G0pltyVoWm6CzWu5FCsXjgzgJP7d2umx8AzQm3AwMPxOXpr9YQefY19/SNOfZD
	m3OEQgMvwV/tJ0FGGVmUWznn2T/njcUVTWq8n3UThI24/RYAGkm0cZ3RWtk/WyjzzhpIsF/nJqY
	Z9QObosML4Aj9l8u2TDHKfs9YgSgVaCkZhqmN7+nnH2auAw==
X-Received: by 2002:a05:600d:2:b0:4bd:cbbf:ef26 with SMTP id 5b1f17b1804b1-4bdcf8b1e9emr251998215e9.25.1798503421232;
        Mon, 28 Dec 2026 16:17:01 -0800 (PST)
Received: from nixos ([2a0d:e487:147e:96aa:d701:3718:7108:e89d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm21211580f8f.4.2026.12.28.16.16.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:16:59 -0800 (PST)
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
Subject: [PATCH v2 2/2] NFSv4: reject id_resolver keys not requested by the idmapper
Date: Tue, 29 Dec 2026 01:16:38 +0100
Message-ID: <20261229001646.338502-2-titouan.ameline@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261229001646.338502-1-titouan.ameline@gmail.com>
References: <20261229000331.333645-1-titouan.ameline@gmail.com>
 <20261229001646.338502-1-titouan.ameline@gmail.com>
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

id_resolver keys carry ID mapping results for the NFS client, which
requests them while using the private id_resolver_cache credentials.
Nothing stops userspace from creating keys of this type itself, and
request_key(2) then has /sbin/request-key run the idmap handler for a
string chosen by the caller, for the same reason described in the
preceding dns_resolver commit: no ->vet_description() hook rejects
callers other than the NFS client itself.

Add one, following the same pattern.  Unlike dns_resolver, no network
reachability from an isolated namespace has been demonstrated through
this specific path; this is included as defense in depth against the
same unauthenticated-upcall shape, not as an independently confirmed
namespace escape.

The id_legacy type is left alone: it has its own ->request_key() and
never runs /sbin/request-key.

This is visible to userspace: request_key(2) and add_key(2) can no longer
create id_resolver keys, even with CAP_SYS_ADMIN, and fail with EPERM.

Fixes: 955a857e0626 ("NFS: new idmapper")
Reported-by: BINAND Nicolas <nibi8z@proton.me>
Signed-off-by: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
---
 fs/nfs/nfs4idmap.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
index f629c397557d..807482be140f 100644
--- a/fs/nfs/nfs4idmap.c
+++ b/fs/nfs/nfs4idmap.c
@@ -183,8 +183,16 @@ static int nfs_map_numeric_to_string(__u32 id, char *buf, size_t buflen)
 	return snprintf(buf, buflen, "%u", id);
 }
 
+static int id_resolver_vet_description(const char *description)
+{
+	if (current_cred() != id_resolver_cache)
+		return -EPERM;
+	return 0;
+}
+
 static struct key_type key_type_id_resolver = {
 	.name		= "id_resolver",
+	.vet_description = id_resolver_vet_description,
 	.preparse	= user_preparse,
 	.free_preparse	= user_free_preparse,
 	.instantiate	= generic_key_instantiate,
-- 
2.51.2

