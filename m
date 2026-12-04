Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373470;
	b=ehIgBkbSWgZd291F044iZ3l6DuZwPG8U2Ak1TkDJahhW+MPzmUK3lWLyTGFSwKfVjyWV
	 VkiaIqhC4jhA16qu8WoIVJxw/Sdbe/6rsoF3zZsNEISfuKt4c4i2SOO9LBI6CeMxHvpEa
	 /Gj7RhKii+2+LI9Pm7nofB2JFglUtzSqsOcrXi2G2mSDVeRsz9qJxN2Wk7fP8zpJIRucY
	 nEKJ10px7a2H7iGiwF5JNNUMidEO96FyD60KZU8ayjxaqTqhUIpWCqIVvZo3K8EMpMbeo
	 gHP/ofnxfPei6htAufS15ql+y5cC0C20ok+/pcvgi6F+RIFD/hTFb2R4BnBcFGq6q8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=mrAHseairiSTnn4sa5XzzQdWio7mFE+uL0DB6UIQ3RM=;
	b=MgC7Jgou3cJeFHiqjZVTrru9i3H9+IPaab0G5nE0kk4B2GCqOtsyEpwVMgu4eZq3GquG
	 KX7XNhjkhZvTQyT0EsBcSbCTUWqayoKLW1ZLML4QOa5umTPXhDlib+R4Wid2n0AOgQZ57
	 3K4gnivBkGmx7Z+TNBLTkv67w8OJWJmGZHhpC9HDzjc0fNtBFILBTAqx93jOg4iQu740F
	 DRhlZvNdktEFMUX1DuS6hGiyDO49wlzSUFKqFA9oxEOR1DASnWaJMQmWHShbJMOXm3AMx
	 oRcDAqUPa+BWhyuG0Tp2QxEs3tFyGRdQkMujFdpL6JMB0+gY25zCqsR6m5Dc6v4QMAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=cUDMheKf;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE8C606A697
	for <keyrings@vger.kernel.org>; Fri,  4 Dec 2026 08:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE8C606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=cUDMheKf
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so386827f8f.3
        for <keyrings@vger.kernel.org>; Fri, 04 Dec 2026 00:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796373466; x=1796978266; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mrAHseairiSTnn4sa5XzzQdWio7mFE+uL0DB6UIQ3RM=;
        b=cUDMheKftrgCyFn7mVy8R6zhBnKrVzmLTUDlC+o1VXMoRGnzbDwpPf7qcEkH2R8xGH
         ujLMQxn4ivd8NwBZMGwYp4oMxulnfUODk1QSVN/9+f+p2f0uaOJnyUeNkrIcRPf0uW5B
         wK6DJQjOF+Qz+nwv07Ar9qQ1nq79atkLMe96pgcJXXmgbF9GCfMJU330k6CYt9WlwHoG
         fi88hCdY0n0osh/GqUn+HRy5pgyOBq/ZqEQqft6nUd+qDuVDCKiORfExjctQT3+wasUW
         muUR/h/q9iYM1GjzcGE5RHCjcq5YzzZVDnG77AYOLhrQo0f/9m8bSwzTBJWcay23nHrS
         Vs0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373466; x=1796978266;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mrAHseairiSTnn4sa5XzzQdWio7mFE+uL0DB6UIQ3RM=;
        b=GJ9ViDTS0ulpEzymPQ5l6pl5nG2u1ES3voJL8iXE4aYsV6icG5AokHIcZ26uhbouOe
         fD3y9goaHBtd/vhnolmn/CYg9dwlCT3D0SA/u5aNwT5lyT7qatw6GcV+ekfqNTqaGddk
         Om0c07uLPH8UFKN513n7EjY8sgeCQBUl+TfkSjb17zEgeWoWIXMwpYZMr5jIWSRIeLOG
         9gb61F/H32RBbiZBMsBeXtq81lg6qXW4MAeNwYKOXXlmsax8MuCm77PlcDw29TP1sCTI
         8FXzfcTZxOxUwjizrMDWwAU6fGifRu+ppQIze86FBAkCjaUmPkPy6k5Lu3PKSFVWpm5K
         53bw==
X-Forwarded-Encrypted: i=1; AL+hErGVKusMqWk0Qvi9VyHcbeiockTqOxZKzn1NOmEwfEa83p7kMh2B6JtvHDdVobfFBTJqJbwCgxA5Og==@vger.kernel.org
X-Gm-Message-State: APuU4Z/0APIoUTvwmAFCYT0b/L4eR2tZudMoQ2UV3t4onb52+UPCAb2C
	SHNA67niA9+hh/WeumbACjswVrAD0bLtfaAb53jPl5R9drd8jEZ0T7Nd/JbUWXDjUjk=
X-Gm-Gg: AZFdTZd4O550pqPIlV4WU0glSEpJ977qZZw7gsAU4nIzH5rqgQ6QJsMXIbS8ZFBslsu
	4u3mJsaiTKoyFTVV7QcoIy6XXceB7pdBDbhCzm4S1pPxvTqFXOneC2kbgnXRQXvhV471TkM48q/
	FIPdldAWvbN7+7ZNBGgMMsEP7r6dHeayvRVh7I+BM2HWvHr9sUDJSINZIeNecN76z23VLasS1jE
	cZSqrJbmUBbH9wJim/dtka7WYgS4oUKWsscu8q3M4qEVhIwlw0iYO6QNHNJ6EgzDb8ERSR0hqr4
	JVToK8nfb1uGjL+GVnDSnzZJ5Z62lgHs6pvKN3AVDvv0bh4EiV/6YpA5xBUZRzvthAqBG7zQUN/
	gU/KaZYEStzbJ/eHdF44uA02YuvMPxHqKUlx5flhzjaVsdNT95zUveWmRdfZoovj930tqTWiJDP
	Yga4+x5Y7/Nn0EC/Puo6LSQvyUNZn8tikC3xWnaOihnhhdwdOXCFxsosZ/TkPQCNbQrG9wUCYgH
	Bdk8ad0o6R/2vrIyCtDavT5mvT7kytQ93HgEuzT01mU6yzbb2Un7Ws+JPKRVRNtHgckwBzqP1tx
	R0axSYITYW50RupVrAtY
X-Received: by 2002:a05:6000:2881:b0:4b8:5ccc:eed7 with SMTP id ffacd0b85a97d-4d1eccedf36mr2298458f8f.51.1796373466354;
        Fri, 04 Dec 2026 00:37:46 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3875698f8f.32.2026.12.04.00.37.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:37:45 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/4] crypto: miscellaneous small fixes
Date: Fri, 04 Dec 2026 11:37:36 +0300
Message-Id: <20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12MTQrCMBBGr1JmbaATpIhXEZFJMrEjkpZJLErp3
 ZvozuX7ft4KmVU4w7lbQXmRLFOqgIcO/EjpzkZCZbC9HdD2R+P1M5fpVlQWoacJ1p+QHEYMEep
 pVo7y/gov1x/nl3uwL83SFo4yG6eU/NiiP19rYdt2yjBG3pgAAAA=
X-Change-ID: 20261204-crypto_trivial-d2c81ab1f1df
To: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Joy Latten <latten@austin.ibm.com>, 
 David Howells <dhowells@redhat.com>, Robbie Harwood <rharwood@redhat.com>, 
 Vivek Goyal <vgoyal@redhat.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-crypto@vger.kernel.org, keyrings@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

These are some small bugs found by an audit at Pereq.  We found a bunch
of other place which didn't implement the RFC correctly or whatever.
But they didn't have a security impact and the code is old and it's not
clear that any users will ever hit them.

However, these are small obvious one liners.  I have tested these with
live reproducers except the patch 3 where just I changed
"smaller > bigger" to "bigger > smaller" in the warning output.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (4):
      crypto: rsassa-pkcs1 - Fix check for no hash prefix
      crypto: ccm - Fix off-by-one in set_msg_len()
      crypto: asymmetric_keys - Fix warning in pefile_strip_sig_wrapper()
      crypto: asymmetric_keys - Print the correct offset in a debug message

 crypto/asymmetric_keys/pkcs7_parser.c  | 2 +-
 crypto/asymmetric_keys/verify_pefile.c | 2 +-
 crypto/ccm.c                           | 2 +-
 crypto/rsassa-pkcs1.c                  | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261204-crypto_trivial-d2c81ab1f1df

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

