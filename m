Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937723;
	b=Mc5U+Ww80auiVGTY2jP6QlnwSMoOd4kqXngSizhEzoRUofwALvTCGWuceCxiu09iGRGD
	 Jk0jziokg4vGh7S6rWHkdcNafjgiGcvRh/qreCTpfjsi3gF3VjMIE5sf4h7oEkFGbVREl
	 bPqw1AmRaLYm7phECNmvRhMI70VVQQhnA4pYLiDYDQnYGmKb9tVgWcA0frnMz1IS7iBby
	 yYUT6eZin3HjfcUxnqt/PCkXOoB3XjFWRxkkU8L5ewJGVmBPTVq8kd0iAmQ+jbS1e2hMX
	 nv2m4AxLmsRJdPR2MeeORZBJFnPXfrA9Dv99m7LrVKQYj67WulINv/T62geNnYP+Pzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RKlHlMrij3BIhs7JgSYEczLSUO1MNEe/34XSmdGczbs=;
	b=cI1fP116a0PaU4qdcq9m07i8J4Dl/sQRLEtPGqFnWGjG46TsdAYM6LlUUAprr+h9m99P
	 FTr7kS0VHVOHZXFvFicl2ebRhde4XuQzEkSgoAOfCiC1knr/G+VATQ2C8zkNxCHjjhLnQ
	 DbUABtSu9+S5K8TcpzBk0MliJfb7YSCHrAQs0knpkRxkYpr27incLLvoOEpwqa5GuamlW
	 WcsN1flkuYxVcsNNzve8mxcuvcrsjfGt+dMG6F5vrxEd1OIwkvMligzWI6F4Wq8z4rT+p
	 sOW0ub1foDkzmQKxjUszIhH6lEtLndAdHxHZIe50nBMvv7N1fY2TczK+tcS9l9KirRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=mk4rjmyD;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E02606A31D
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 21:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12E02606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=mk4rjmyD
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso51060b3a.2
        for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 13:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796937721; x=1797542521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RKlHlMrij3BIhs7JgSYEczLSUO1MNEe/34XSmdGczbs=;
        b=mk4rjmyD8cMnvHZbBRP0NR481KHRzDFMrhEvqN4H8/ZlbQ4TlUyqx04UImGLsPaxHj
         Yow4w1ivXZj/rSvtmZuQC0rBDJWT/9ScCYLarSY4z4+ionUBw4a23eQkY3i8LJSZO+Ps
         s9OcYix422Fe8aptVi1Wmg2xsXcJHt8lxciiOXhc3omo3QVTqpPoKsVXt1Ep/oQfDyE/
         Kp3s6Hwg7o74VowM4KlV6NG2PekOB/gw3aGG4MrHfQMkS9kqpEwjG0FeMQdNG0PupPT+
         EaVgoXmA24Q/XeGLxlr//ZDL5FFyKMI0F0e/njO+3j6xyQytzHiURkt4RYaDszWV4pF+
         f3Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937721; x=1797542521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RKlHlMrij3BIhs7JgSYEczLSUO1MNEe/34XSmdGczbs=;
        b=B3jBwsRgMoQkriXLiE1MgFBP5bswTW8qP9D9Db7OH+LLVDBflR8D7grP7hYMDhFnv/
         dk9ImOxl24IqNHZtWR3ttcCKb0dhOMdYQBY96bAKMoOS10Qs3GsPLlm71OFeagpeFM/2
         X7SOYhvwfNIVmauACU05RH4g8d1XVPfvetP7PexPX0V8hU5OJycDe1MYhO24NocC7DLf
         guqNNAhi15GSNAanbPpIHtZyC4xSCeZdjjXoNLledSckmb4A9FK39GdkyghssYpedPl2
         hq47KCe/nPOmY7MUL5mY2ZbnV2PmcHMthSkYOw91gi1U5SfdbuavHKkwvQW9dGEOzBsg
         +5TQ==
X-Forwarded-Encrypted: i=1; AL+hErG8Jx4ez1kxh/YbrHD71Att8e9UFgU0II7mcz29kQmT/w5D47ejFVTik2LVMBidYsDpyyZbryZg0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0I5LGg+jxlJAv/wrvUG7mdwqi2rn7xJ1Xyz6YKwnfg8sMdo0G
	BxcjDhXviyml2ZY2106G9ON++fkFU7TbG7F9i/qKe13MTUldMlhAp5gN9IIRYQ3nq+nBosGtG0a
	zaI++Xwq6qSeNY8tje390EJcu3Hc9GgMqraX5Thvd9wERtPbUwQuk
X-Gm-Gg: AZFdTZfW7CLk8LCwkOeIreU21xjlCLo3Ip9wXx5cDbb0zyOuimBLMfs0PYaimDMoT37
	xkiZCNOV9/AyUiW2TIyXyVxiuNETc0oAPiiTNArtraBH9tjczlEZNyBXVSzG/sRN/IGN9fUOpeT
	K/do+dWD9zslOGWcJPueVjnVzi2SoOjFxFGOXzmvp/JrxpNmV+Vmlh3iVWmsqdJmWrsSVmhLkdh
	3fU0MKL5dv0LUs77okMA0/meRlZnefXq0EQ47VdpvDg0/wHutKThkDYfFtnTRXvyij+OiPLqcpL
	dqX11b3Vhw8Rq6vlDdObLNKxi1sXcvITUc2UUOr6dHbAyWpWomuhLFdzL5EaYklSg+JDc4aptt4
	qOKDTxF7KVGpp+QIyyIhG7zjVfzc=
X-Received: by 2002:a17:90b:2e42:b0:3ac:ea3b:f28b with SMTP id 98e67ed59e1d1-3b8ba8041b2mr257856a91.24.1796937721347;
        Thu, 10 Dec 2026 13:22:01 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bc437c35sm53564a91.4.2026.12.10.13.22.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 13:22:01 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] KEYS: Refund link quota in keyring_gc()
Date: Thu, 10 Dec 2026 13:21:59 -0800
Message-ID: <e4878798-3b3a-40bc-868e-951869cd5ecc@mid.andrii.net>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

keyring_gc() drops links to dead keys without giving back the
KEYQUOTA_LINK_BYTES each one is charged, so the keyring's owner can run
out of key quota even on an empty keyring with no links. The charge
stays with the owner also when another user made the links, so a user
allowed to link or write to someone else's keyring impacts that user's
key quota even when no links exist anymore. Recharge the keyring for
the links that assoc_array_gc() leaves.

Fixes: b2a4df200d57 ("KEYS: Expand the capacity of a keyring")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Found with a custom-written formal model of the keyring code;
reproduced on unmodified mainline, without kernel changes.
Tested on e844957d87c0 (KASAN, panic_on_warn=1, and lockdep): without
the patch, fewer than 5000 key adds and invalidations, by the keyring's
owner or by a user allowed to link it, use up the owner's entire
default quota of 20000 bytes while the keyring stays empty; with it,
no quota is lost (two boots each; the owner's case also on v7.3.8 and
v6.12.121; reproducer on request).

Affected: every kernel since v3.13 (b2a4df200d57). Shown on mainline,
v7.3.8 and v6.12.121; by reading, the same in 5.10.y, 5.15.y, 6.1.y,
6.6.y and 6.18.y, where the patch applies unchanged.

I take it that the kernel trusts anyone granted access to a keyring to
use its owner's quota responsibly (is that actually expected and
documented?); this is the edge case where quota is lost through no
one's fault.

Workaround: KEYCTL_CLEAR or revoking the keyring gives the bytes back.
Both also drop every link the keyring still holds, so they fit only a
keyring with no live links left in it.

"KEYS: Replace assoc_array with rhashtable" (v13) [1] keeps the same
gap in its keyring_gc(), so this patch will need rebasing on top of it.

The code was explained to a Sasquatch as part of established (newly)
Pacific Northwest pair programming practice. He said "Whoops". /s

[1] https://lore.kernel.org/r/20261114193631.731615-1-jarkko@kernel.org

 security/keys/keyring.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 357f56360810..79625bb31118 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -1766,6 +1766,8 @@ void keyring_gc(struct key *keyring, time64_t limit)
 	down_write(&keyring->sem);
 	assoc_array_gc(&keyring->keys, &keyring_assoc_array_ops,
 		       keyring_gc_select_iterator, &limit);
+	key_payload_reserve(keyring,
+			    keyring->keys.nr_leaves_on_tree * KEYQUOTA_LINK_BYTES);
 	up_write(&keyring->sem);
 	kleave(" [gc]");
 }

base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
-- 
2.53.0

