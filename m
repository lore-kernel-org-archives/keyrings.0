Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502728;
	b=RKhtOy2y/NlceJXNnndtslP3QqbU3nW9I9lnBHxknQxW+WP6i6O+7QMwnmhlzOgl3k4S
	 UgUgjid11PMA+eGK/eno5JIjabNj8tcWs3t8EiiBgP538Dgj7Ov5ldOVm/u1xC3YdSpg0
	 vYUHpjl7o/6WUwflwRqLW0IPag6SPL0WAW4aonEVerGgf5fmMNkK7zUwLhXrSwxxGHFa+
	 kb56j+LrRcwE8IUVHIg+MJ4pYqfeIydMuaI35Cr+eIiGL0G+nZVjSvgBiqe6DLpGpFBXg
	 tkl5sIjMp/YW9rV7Ac3hBogWZ8sFPLaNNLh+1dnqc/Wi1DoHGpqCFmkJQZTzsjhNxLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rPasmAT2k5pU5OusQ6nOzDPTKNak5+DXlaaogPuYTv0=;
	b=1+yc0el60tbyBl32Xqws8IcjKiXzdBPSP8s7PkiaM74n72nMBbgtdxbYW6ieRvVBHn0F
	 QhlG1s2v8pdM+ECUdsFBzB2SxOWo6EA6+0CiL+EuF0dKwRk8Sn0abHAUa7K8tjEXYSFFF
	 O7a7xeTxek0ImYB967N0VHZqRQdzjpHvSVdvgFGexminPLpD5g42dAhVakKqP2ag95ydp
	 0Od7QaeqKN7XlIDm4nI/VvliEmihR3OoBSxs9iBMmUHsLUI11+YRFT328s2vnAOk7ib8Y
	 P1uRXE8gKSZ3qDZ4327p6VO7nKd4oIXeDkNGnqIuVdeUNBXLWGCPZXf7IbhKs5Q3n5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9eeAapS;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1796606A330
	for <keyrings@vger.kernel.org>; Tue, 29 Dec 2026 00:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1796606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9eeAapS
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f15e363f36so2146175f8f.2
        for <keyrings@vger.kernel.org>; Mon, 28 Dec 2026 16:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798502726; x=1799107526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rPasmAT2k5pU5OusQ6nOzDPTKNak5+DXlaaogPuYTv0=;
        b=R9eeAapSo/H80ZsJZu35pEkdcwW3szkZ+i7ktd4qt7wSWX2q9gmjXwk2m5YzqAoAyY
         hSRvJWJCUrVEemIyZLZ8hpiYFfhClr+qTph10ROMtykSuqtvIPmCekL5AJsDqNdk/DAT
         k/6QGuaO1FzSjcyfxYV187pjX4aGjQZnWZTtVFrq+St78h8EoE3/PVG7oWDbKciLk97c
         uh1Kr1eDUKj91AsP6XKCMtny4qZZNLtHkFScqDkt8sl8b3zre2dqmBqbmjf3kBvuELBK
         foy89WSDbA1xEgZg7Yrx13WnxVe7wOX9fhdlh/Ednc25bIJoepzXGdnObHn316bWuKkl
         jRAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798502726; x=1799107526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rPasmAT2k5pU5OusQ6nOzDPTKNak5+DXlaaogPuYTv0=;
        b=aefLC/5x5dnDS4T9cZZ9wVHpy4bwXqRQ5Zy0IVDrNHhKQT32RMAFWsJw1P4IwqkHSP
         GIsA5hcyjGtsM59e3vwsRE/VLFcYTpbzQTx3aLpBrndfAS6Jrb2GATISJXdFSsT6evt+
         BqcX28+SugDuFi7NUMY6eyFUfTjTQGmgg1tCrUIqXaMmvydKMD+NvxD7kPc+Dpq71gyX
         GmbKEUnbMchnT3yvKu2FdvVwQ846rmDB9kpUBwWNcgsYqylOi7nI990qM/7N0ToB2hvz
         /L3DspLXXYFpsJ4j7labFp40l6SHAzXtP9kq3Yyha0zku9bQsPRNgBWTTSPSWL9D59HN
         +//A==
X-Forwarded-Encrypted: i=1; AL+hErF+2Md9PkvmX1G0g6CsMBoZdEzA3TkAuzsUv49oYQhjF1a4VNRMdIdQ8MHqtHQ1gDoyKR67/6+zZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+ZTe/sbIy8HmvIyMIoMlCt0WE0yzoDpGL7d5QWnDeXCgX3QN1
	7r595fbLDXafawlSe6qdQafyBo8d/D9UkMNUriFsM7iiBVxnp6RnpIuN
X-Gm-Gg: AZFdTZen60STaIOOIzpU8pULDgHS5SIq+fTeenQwgSUgH12OrH6h4I2mVRnnRIC2Urr
	/aPlbxYHgIy29ZWU+uiHlZn0qvCT8pfVbSbWl/psrNZxig57DJCsOKRUARzPkux52Jh3J3LeWtW
	3J7eRpRmO30ADx5r3MJXGNCTC4Rrvmk+QdT+OB4pq7YuU0OuXixepHssT5l5BV0lesneX8omcrZ
	gQ1ttFrEA2JA9fC20iN9GwbZTfDYaIITBivuCYXtUnsLMNtgu8zOmmPyQNpgTyt29B8BpJuOA18
	6j46htRwAzObGdcqdp1RCa3GTpZTuR7lCfH3+FxhlqLAfZRuHRITLFM12BmMnfdBtWV0AeHzFdL
	LfusaaHUrz5fUiMhLMruEqybIUYtoRElnCQzs8mVQqvzA5qqGAHoADLiO9T0wmmzU+ruExCYW2g
	7VyeV7/Fybyva199hoWYBKy3fiMsuIbjRymLnQDMc98qUhgvwHsM+89pCzKq03t7lFf6xq9KbX7
	3tjA0fBab1XbZZyc3fVDxyLUFezMs1u9wQDOCl4577fdSLgepoyu4YRutaLD96dzVnGKuUUvaix
	/Bv9Tt6AR28stXB2edH4C4R4qU/25ZyogGE0+Qui/5TC+1o5mKIKWxa+0oJYJPYnvEJ7MD+gyOA
	GmIIOjgAkkUcL0k/pk1rlOfWhbL7qpANznLw1bMfwhhkTJqBXVmIwm6rPRRxyyhpyBiU=
X-Received: by 2002:a05:600d:1c:b0:4bd:c31d:ba4a with SMTP id 5b1f17b1804b1-4bdcf85c60dmr247267115e9.2.1798502726260;
        Mon, 28 Dec 2026 16:05:26 -0800 (PST)
Received: from nixos ([2a0d:e487:147e:96aa:d701:3718:7108:e89d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm510940235e9.3.2026.12.28.16.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:05:25 -0800 (PST)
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
Subject: [PATCH 2/2] NFSv4: reject id_resolver keys not requested by the idmapper
Date: Tue, 29 Dec 2026 01:03:10 +0100
Message-ID: <20261229000331.333645-2-titouan.ameline@gmail.com>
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

